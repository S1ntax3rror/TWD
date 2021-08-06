class_name Player
extends KinematicBody2D

signal hp_changed(new_hp)
signal hp_max_changed(new_hp_max)
signal died()

onready var dagger = preload("res://Entities/Weapons/PlayerDagger.tscn")
onready var animator = $AnimationPlayer
onready var hit_box = $HurtBox
onready var hurt_box = $HurtBox

const DAMAGE_INDICATOR = preload("res://UI/DamageIndicator.tscn")

export var speed = 250
export var dash_range = 2000
export var dash_time = 0.15
export var bullet_speed = 2000
export var weapon = "dagger"

export var EFFECT_HIT: PackedScene = null
export var EFFECT_DIED: PackedScene = null

var current_animation = "Run_Right"
var velocity = Vector2(0,0)
var direction = Vector2(0,0)
var size:int  = 64
var hp_max: int = 100 setget set_max_hp
var hp: int = hp_max setget set_hp, get_hp

func _ready():
	pass


func _physics_process(_delta):
	pass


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


func spawn_effect(EFFECT: PackedScene, effect_position: Vector2 = global_position):
	if EFFECT:
		var effect = EFFECT.instance()
		get_tree().current_scene.add_child(effect)
		effect.global_position = effect_position
		effect.global_position = effect_position
		return effect

func spawn_dmg_indicator(damage: int):
	var indicator = spawn_effect(DAMAGE_INDICATOR)
	if indicator:
		indicator.label.text = str(damage)

#unc handle_hit():
#	var dmg = 20
#	hp -= dmg
#	spawn_effect(EFFECT_HIT)
#	spawn_dmg_indicator(dmg)
#	print("bad")
