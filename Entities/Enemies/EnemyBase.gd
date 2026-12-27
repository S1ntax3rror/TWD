class_name EnemyBase
extends CharacterBody2D

signal hp_changed(new_hp)
#signal hp_max_changed(new_hp_max)

@onready var sprite = $Sprite2D
@onready var coll_shape = $CollisionShape2D
@onready var animation_player = $AnimationPlayer
@onready var hurt_box = $EnemyHurtBox
@onready var line_of_sight = $LineOfSight
@onready var health_bar = $HealthBar
@onready var knock_enabler = $KnockbackEnabler
@onready var death_audio = $AudioStreamPlayer2D
@onready var hit_effect = preload("res://Entities/Effects/Hiteffect.tscn")
@onready var death_effect = preload("res://Entities/Effects/Deatheffect.tscn")
const DAMAGE_INDICATOR = preload("res://UI/Scenes/DamageIndicator.tscn")

var _rng := RandomNumberGenerator.new()
var path: Array = [] 
var level_navigaition: Node2D = null
var player = null
var player_dead = false
var hp_max: float = 100: get = get_hp_max, set = set_max_hp

@export var speed = 200
@export var bullet_speed = 2000
@export var melee_attack_cooldown = 0.05
@export var shield = 0.1
@export var hp: float = hp_max: get = get_hp, set = set_hp

var visibility_range = 150
var attack_range = 300
var ranged_attack_cooldown = 0.2
var size = 64
var direction = Vector2(0,0)
var state = "idle"
var player_spotted = false
var receives_knockback = true
var bullet_name = null
var worth = 10
var named = "unnamed"
var knockback_modifier = 5
var knockback_tween: Tween = null
var enemie_type : String
var last_seen_pos: Vector2


func _ready():
	await get_tree().process_frame
	line_of_sight.set_target_position(Vector2(visibility_range, 0))
	var tree = get_tree()
	if tree.has_group("LevelNavigation") and AL.bossfight == false:
		level_navigaition = tree.get_nodes_in_group("LevelNavigation")[0]
	elif tree.has_group("LevelNavigation") and AL.bossfight == true:
		level_navigaition = tree.get_nodes_in_group("LevelNavigation")[1]
	if tree.has_group("Player"):
		player = tree.get_nodes_in_group("Player")[0]

func navigate(): #define next position to go to
	if path.size() > 1:
		velocity = global_position.direction_to(path[1]) * speed
		
		if is_equal_approx(global_position.x, path[0].x) and is_equal_approx(global_position.y, path[0].y):
			path.pop_front()


func generate_path():
	if level_navigaition != null and player != null:
		path = find_path_to(player.global_position)


func find_path_to(target: Vector2) -> Array:
	return Array(NavigationServer2D.map_get_path(get_world_2d().navigation_map, global_position, target, false))


func check_player_in_range() -> bool:
	var collider = line_of_sight.get_collider()
	if collider and collider.is_in_group("Player"):
		player_spotted = true
		return true
	return false


func check_player_in_attack_range() -> bool:
	var collider = line_of_sight.get_collider()
	if collider and collider.is_in_group("Player"):
		var collision_point = player.global_position
		if collision_point.distance_to(global_position) <= attack_range:
			return true
	return false


func set_hp(setter_hp):
	hp = clamp(setter_hp, 0, hp_max)
	emit_signal("hp_changed", hp)
	


func set_max_hp(variable):
	hp_max = max(variable, 0)


func get_hp():
	return hp


func get_hp_max():
	return hp_max


func receive_knockback(damage_source_pos: Vector2, received_damage: int):
	if receives_knockback:
		var knockback_direction = damage_source_pos.direction_to(self.global_position)
		var knockback_strength = received_damage * knockback_modifier
		var knockback = knockback_direction * knockback_strength
		knock_enabler.enabled = true
		knock_enabler.set_target_position(to_local(global_position+knockback))
		knock_enabler.add_exception(self)
		knock_enabler.force_raycast_update()
		if not knock_enabler.is_colliding():
			if knockback_tween:
				knockback_tween.kill()
			knockback_tween = create_tween()
			knockback_tween.tween_property(self, "global_position", global_position+knockback, 0.05)
		knock_enabler.enabled = false


#Handles enemie death
func death():
	AL.enemiesslain += 1
	set_physics_process(false)
	spawn_effect(death_effect)
	death_audio.play()
	$EnemyHurtBox.monitorable = false
	$EnemyHurtBox.monitoring = false
	hide()
	if player:
		var gold = _rng.randi_range(worth/3*2,worth)
		player.interface.score_update(gold)
	$Timer.start(0.3)
	await $Timer.timeout
	queue_free()


#spawns effects
func spawn_effect(EFFECT: PackedScene, effect_position: Vector2 = global_position):
	if EFFECT:
		var effect = EFFECT.instantiate()
		get_tree().current_scene.add_child(effect)
		effect.global_position = effect_position
		effect.global_position = effect_position
		return effect


#Shows damage taken
func spawn_dmg_indicator(damage: int):
	var indicator = spawn_effect(DAMAGE_INDICATOR, global_position+Vector2(_rng.randi_range(-size/0.7, size/0.7), _rng.randi_range(-size*0.4-size/2, -size-size/2)))
	if indicator:
		indicator.label.text = str(damage)


func _on_EnemyHurtBox_area_entered(area):
	if area.is_in_group("HurtsEnemie"):
		var base_dmg = area.damage
		var true_dmg = AL.calc_dmg(base_dmg, shield)
		set_hp(hp-true_dmg)
		spawn_effect(hit_effect)
		spawn_dmg_indicator(base_dmg)
		
		receive_knockback(area.global_position, base_dmg)


func _on_EnemyBase_hp_changed(new_hp):
	if hp == 0:
		state = "died"
	if hp != hp_max:
		if not health_bar.is_visible_in_tree():
			health_bar.show()
		health_bar.animate_hp_change(new_hp)


func _on_VisibilityNotifier2D_screen_entered():
	set_physics_process(true)


func _on_VisibilityNotifier2D_screen_exited():
	set_physics_process(false)
