class_name Player
extends KinematicBody2D

signal hp_changed(new_hp)
signal hp_max_changed(new_hp_max)
signal died()

onready var dagger = preload("res://Entities/Weapons/PlayerDagger.tscn")
onready var blaster = preload("res://Entities/Weapons/Blaster.tscn")
const DAMAGE_INDICATOR = preload("res://UI/DamageIndicator.tscn")
onready var animator = $AnimationPlayer
onready var hurt_box = $PlayerHurtBox
onready var health_bar = $HealthBar

export var speed = 250
export var dash_range = 2000
export var dash_time = 0.15
export var bullet_speed = 2000
export var weapon = "dagger"

export var hit_effect: PackedScene = null
export var EFFECT_DIED: PackedScene = null

var current_animation = "Run_Right"
var velocity = Vector2(0,0)
var direction = Vector2(0,0)
var size:int  = 64
var hp_max: int = 100 setget set_max_hp
var hp: int = hp_max setget set_hp, get_hp
var dead = false


func _ready():
	pass


func _physics_process(_delta):
	pass


func set_hp(variable):
	hp = clamp(variable, 0, hp_max)
	emit_signal("hp_changed", hp)
	print("hp: ", hp, "  dmg: ", variable)
	if hp == 0:
		print("emmit died")
		emit_signal("died")
	if hp != hp_max:
		health_bar.animate_hp_change(hp)
		health_bar.show()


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


func _on_PlayerHurtBox_area_entered(area):
	if area.player_or_enemie != "player" and dead == false:
		set_hp(hp-area.damage)
		spawn_effect(hit_effect)
		spawn_dmg_indicator(area.damage)
