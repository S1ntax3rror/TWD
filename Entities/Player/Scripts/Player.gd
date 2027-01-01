class_name Player
extends CharacterBody2D

signal hp_changed(new_hp)
signal hp_max_changed(new_hp_max)
signal died()

const DAMAGE_INDICATOR = preload("res://UI/Scenes/DamageIndicator.tscn")

@onready var dagger = preload("res://Entities/Weapons/PlayerDagger.tscn")
@onready var blaster = preload("res://Entities/Weapons/Blaster.tscn")
@onready var animator = $AnimationPlayer
@onready var hurt_box = $PlayerHurtBox
@onready var interface = $CanvasLayer/Interface
@onready var walk_sound = $Walksound
@onready var dash_sound = $Dashsound
@onready var death_sound = $DeathSound
@onready var cam = $Camera2D
@onready var continue_to_end = $Continue
@onready var scoresteal = $CanvasLayer/Interface/ScoreCounter
@onready var EnterEndLable = $CanvasLayer/Interface/EnterEnd

#Movement
@export var speed = 500
@export var acceleration_time = 0.05
@export var stop_time = 0.03
@export var dash_distance = 300.0
@export var dash_time = 0.15
@export var max_dash_charges = 1 # more charges are planned as an upgrade
@export var dash_recharge_time = 0.6
#Camera
@export var look_ahead = 90.0
@export var look_ahead_speed = 6.0

@export var bullet_speed = 2000
@export var weapon = "dagger"

@export var hit_effect: PackedScene = null
@export var EFFECT_DIED: PackedScene = null

const INPUT_BUFFER = 0.12 # a button pressed slightly too early still counts
const LUNGE_WINDOW = 0.2
const PROTECTION_GRACE = 0.03 # hits are reported one physics step late
const ENEMY_LAYER = 3

var direction = Vector2.RIGHT # last steered direction, always of length 1
var facing = "Right"
var dash_charges = max_dash_charges
var dash_recharge = 0.0
var dash_buffer = 0.0
var dash_protection = 0.0
var dash_refunded = false
var dodged_areas = []
var since_dash = 1000.0
var attack_buffer = 0.0
var attack_aim = Vector2.ZERO # zero means: aim with the mouse
var aims_with_mouse = true
var size:int  = 64
var hp_max: int = 250: set = set_max_hp
var hp: int = hp_max: get = get_hp, set = set_hp
var dead = false
var score = 0
var main_weapon = "dagger"
var secondary_weapon = "blaser"
var _rng = RandomNumberGenerator.new()


func _ready():
	await get_tree().process_frame
	interface.initialize(hp, hp_max, score)
	dash_charges = max_dash_charges
	cam.zoom = Vector2.ONE / 1.75 # Godot 4 zoom is inverted: smaller shows more
#	cam.zoom = Vector2(5,5)


#Runs before the states, which are children
func _process(delta):
	read_buttons(delta)
	recharge_dash(delta)
	update_camera(delta)


func read_buttons(delta):
	dash_buffer -= delta
	attack_buffer -= delta
	if Input.is_action_just_pressed("Dash"):
		dash_buffer = INPUT_BUFFER
	var arrows = arrow_aim()
	if Input.is_action_just_pressed("Attack"):
		attack_buffer = INPUT_BUFFER
		attack_aim = Vector2.ZERO
		aims_with_mouse = true
	elif arrows != Vector2.ZERO and (Input.is_action_just_pressed("attack_left") or Input.is_action_just_pressed("attack_right") or Input.is_action_just_pressed("attack_up") or Input.is_action_just_pressed("attack_down")):
		attack_buffer = INPUT_BUFFER
		attack_aim = arrows
		aims_with_mouse = false


#The state to switch to next, or "" when nothing was requested
func next_action() -> String:
	if dead:
		return "Died"
	if dash_buffer > 0 and dash_charges > 0:
		return "Dash"
	if attack_buffer > 0:
		return "Attack"
	if Input.is_action_just_pressed("switch_weapon"):
		return "SwitchWeapon"
	return ""


func move_input() -> Vector2:
	return Input.get_vector("move_left", "move_right", "move_up", "move_down")


func arrow_aim() -> Vector2:
	return Input.get_vector("attack_left", "attack_right", "attack_up", "attack_down").normalized()


func walk(delta):
	var input = move_input()
	var rate = speed / (stop_time if input == Vector2.ZERO else acceleration_time)
	if input != Vector2.ZERO:
		steer(input)
		if velocity.dot(input) < 0:
			rate *= 2
	velocity = velocity.move_toward(input * speed, rate * delta)
	move_and_slide()


func steer(input: Vector2):
	direction = input.normalized()
	if not is_zero_approx(direction.x):
		facing = "Right" if direction.x > 0 else "Left"


func play_facing(animation: String):
	animator.play(animation + "_" + facing)


#Direction of the requested attack
func take_attack() -> Vector2:
	attack_buffer = 0.0
	if attack_aim != Vector2.ZERO:
		return attack_aim
	var aim = global_position.direction_to(get_global_mouse_position())
	return aim if aim != Vector2.ZERO else direction


func can_lunge() -> bool:
	return since_dash < LUNGE_WINDOW


func recharge_dash(delta):
	since_dash += delta
	if dash_charges < max_dash_charges:
		dash_recharge += delta
		if dash_recharge >= dash_recharge_time:
			dash_recharge = 0.0
			dash_charges += 1
	if dash_protection > 0:
		dash_protection -= delta
		if dash_protection <= 0:
			end_dash_protection()


func start_dash():
	dash_buffer = 0.0
	dash_charges -= 1
	dash_refunded = false
	if move_input() != Vector2.ZERO:
		steer(move_input())
	play_facing("Run")
	set_collision_mask_value(ENEMY_LAYER, false) # pass through monsters
	keep_dash_protection()
	dash_sound.pitch_scale = 1.0
	dash_sound.play()


func keep_dash_protection():
	dash_protection = PROTECTION_GRACE


func finish_dash():
	set_collision_mask_value(ENEMY_LAYER, true)
	velocity = direction * speed
	since_dash = 0.0


#Attacks that cannot be absorbed still hurt when the dash ends inside them
func end_dash_protection():
	for area in dodged_areas:
		if is_instance_valid(area) and hurt_box.overlaps_area(area):
			take_hit(area)
	dodged_areas.clear()


#One dash returns at most one charge, no matter how many attacks it absorbs
func absorb(area):
	area.absorb()
	if not dash_refunded:
		dash_refunded = true
		dash_charges = min(dash_charges + 1, max_dash_charges)
	dash_sound.pitch_scale = 1.6
	dash_sound.play()
	$Sprite2D.modulate = Color(1.5, 3, 4)
	create_tween().tween_property($Sprite2D, "modulate", Color.WHITE, 0.25)


#Fading copy of the player, left behind while dashing
func spawn_ghost():
	var ghost = $Sprite2D.duplicate()
	get_tree().current_scene.add_child(ghost)
	ghost.global_transform = $Sprite2D.global_transform
	ghost.modulate = Color(0.5, 0.9, 1, 0.5)
	var tween = ghost.create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, 0.2)
	tween.tween_callback(ghost.queue_free)


#The camera looks slightly ahead towards the aim
func update_camera(delta):
	var ahead = arrow_aim()
	if aims_with_mouse:
		var half_view = get_viewport_rect().size / 2
		ahead = ((get_viewport().get_mouse_position() - half_view) / half_view).limit_length(1)
	if dead:
		ahead = Vector2.ZERO
	cam.offset = cam.offset.lerp(ahead * look_ahead, 1 - exp(-look_ahead_speed * delta))


func _physics_process(_delta):
	if AL.boss_slain == true:
		if Input.is_action_pressed("continue"):
# warning-ignore:return_value_discarded
			get_tree().change_scene_to_file("res://Screens/EndScreen.tscn")
	AL.player_pos = global_position


func set_hp(variable):
	if AL.boss_death == true:
		pass
	else:
# warning-ignore:narrowing_conversion
		hp = clamp(variable, 0, hp_max)
		emit_signal("hp_changed", hp)


func set_max_hp(variable):
# warning-ignore:narrowing_conversion
	hp_max = max(variable, 0)
	emit_signal("hp_max_changed", hp_max)
	self.hp = hp

func get_hp():
	return hp


func spawn_effect(EFFECT: PackedScene, effect_position: Vector2 = global_position):
	if EFFECT:
		var effect = EFFECT.instantiate()
		get_tree().current_scene.add_child(effect)
		effect.global_position = effect_position
		effect.global_position = effect_position
		return effect


func spawn_dmg_indicator(damage: int):
	var indicator = spawn_effect(DAMAGE_INDICATOR,  global_position+Vector2(_rng.randi_range(-size/1, size/1), _rng.randi_range(-size*0.4-size/2, -size-size/2)))
	if indicator:
		indicator.label.text = str(damage)


func enter_endscreen():
	continue_to_end.play("Bounce")


func update_end():
	AL.score = scoresteal.score
	EnterEndLable.show()
	continue_to_end.play("Bounce")


func _on_PlayerHurtBox_area_entered(area):
	if "player_or_enemie" in area:
		if area.player_or_enemie != self.name and dead == false:
			if dash_protection <= 0:
				take_hit(area)
			elif area.absorbable:
				absorb(area)
			else:
				dodged_areas.append(area)


func take_hit(area):
	set_hp(hp-area.damage)
	spawn_effect(hit_effect)
	spawn_dmg_indicator(area.damage)


func _on_player_hp_changed(new_hp):
	interface.change_hp(new_hp)
	if hp == 0:
		emit_signal("died")


# warning-ignore:unused_argument
func _on_player_hp_max_changed(new_hp_max):
	pass # Replace with function body.
