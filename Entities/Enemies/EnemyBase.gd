class_name EnemyBase
extends KinematicBody2D

onready var hit_effect = preload("res://Entities/Effects/Hiteffect.tscn")
onready var death_effect = preload("res://Entities/Effects/Deatheffect.tscn")
onready var sprite = $Sprite
onready var coll_shape = $CollisionShape2D
onready var animation_player = $AnimationPlayer
onready var hit_box = $HurtBox
onready var hurt_box = $HurtBox

const DAMAGE_INDICATOR = preload("res://UI/DamageIndicator.tscn")

export var speed = 200
export var bullet_speed = 2000

var _rng := RandomNumberGenerator.new()
var hp_max: int = 100 setget set_max_hp
var hp: int = hp_max setget set_hp, get_hp
var size = 64
var velocity = Vector2.ZERO
var direction = Vector2(0,0)
var state = "idle"


func _ready():
	pass


func _physics_process(_delta):
	if state == "idle":
		pass
	elif state == "run":
		move(velocity)
	elif state == "attack":
		pass
	
	if hp <= 0:
		death()


func set_hp(variable):
	hp = clamp(variable, 0, hp_max)
	emit_signal("hp_changed", hp)
	if hp == 0:
		emit_signal("died")


func set_max_hp(variable):
	hp_max = max(variable, 0)
	emit_signal("hp_max_changed", hp_max)
	self.hp = hp


func get_hp():
	return hp


func move(velocity: Vector2):
	velocity = move_and_slide(velocity)

#Handles beeing hit
func handle_hit():
	var dmg = 20
	hp -= dmg
	spawn_effect(hit_effect)
	spawn_dmg_indicator(dmg)


#Handles enemie death
func death():
	spawn_effect(death_effect)
	queue_free()


#spawns effects
func spawn_effect(EFFECT: PackedScene, effect_position: Vector2 = global_position):
	if EFFECT:
		var effect = EFFECT.instance()
		get_tree().current_scene.add_child(effect)
		effect.global_position = effect_position
		effect.global_position = effect_position
		return effect

#activates enemie if player is close enough
func _on_Vision_body_entered(body):
	if body.name == "player":
		state = "run"

#Shows damage taken
func spawn_dmg_indicator(damage: int):
	var indicator = spawn_effect(DAMAGE_INDICATOR, global_position+Vector2(_rng.randi_range(-size/2, size/2), _rng.randi_range(-size*0.4, -size*0.6)))
	if indicator:
		indicator.label.text = str(damage)


func _on_HurtBox_area_entered(hitbox):
	var base_dmg = hitbox.damage
	self.hp -= base_dmg
	print("dmg taken", hitbox.name)
