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

@export var speed = 250
@export var dash_range = 2000
@export var dash_time = 0.15
@export var bullet_speed = 2000
@export var weapon = "dagger"

@export var hit_effect: PackedScene = null
@export var EFFECT_DIED: PackedScene = null

var current_animation = "Run_Right"
var direction = Vector2(0,0)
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
	cam.zoom = Vector2.ONE / 1.75 # Godot 4 zoom is inverted: smaller shows more
#	cam.zoom = Vector2(5,5)


# warning-ignore:unused_argument
func _physics_process(delta):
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
			set_hp(hp-area.damage)
			spawn_effect(hit_effect)
			spawn_dmg_indicator(area.damage)
#		print("dmg taken", "  ", area.name, self.name)


func _on_player_hp_changed(new_hp):
	interface.change_hp(new_hp)
	if hp == 0:
		emit_signal("died")


# warning-ignore:unused_argument
func _on_player_hp_max_changed(new_hp_max):
	pass # Replace with function body.
