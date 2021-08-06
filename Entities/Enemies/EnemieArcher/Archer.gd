class_name Archer
extends KinematicBody2D


const DAMAGE_INDICATOR = preload("res://UI/DamageIndicator.tscn")

export var speed = 200
export var bullet_speed = 2000
export var hp = 100

export var EFFECT_HIT: PackedScene = null
export var EFFECT_DIED: PackedScene = null

var size = 64
var velocity = Vector2(0,0)
var direction = Vector2(0,0)
var state = "idle"


func _ready():
	pass


func _physics_process(_delta):
	if state == "idle":
		pass
	elif state == "run":
		pass
	elif state == "attack":
		pass
	
	if hp <= 0:
		death()


#Handles beeing hit
func handle_hit():
	var dmg = 20
	hp -= dmg
	spawn_effect(EFFECT_HIT)
	spawn_dmg_indicator(dmg)


func spawn_dmg_indicator(damage: int):
	var indicator = spawn_effect(DAMAGE_INDICATOR)
	if indicator:
		indicator.label.text = str(damage)


#Handles enemie death
func death():
	spawn_effect(EFFECT_DIED)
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

