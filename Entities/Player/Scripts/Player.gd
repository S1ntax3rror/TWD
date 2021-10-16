class_name Player
extends KinematicBody2D

signal hp_changed(new_hp)
signal hp_max_changed(new_hp_max)
signal died()

const DAMAGE_INDICATOR = preload("res://UI/Scenes/DamageIndicator.tscn")

onready var dagger = preload("res://Entities/Weapons/PlayerDagger.tscn")
onready var blaster = preload("res://Entities/Weapons/Blaster.tscn")
onready var animator = $AnimationPlayer
onready var hurt_box = $PlayerHurtBox
onready var interface = $CanvasLayer/Interface
onready var walk_sound = $Walksound
onready var dash_sound = $Dashsound
onready var death_sound = $DeathSound
onready var cam = $Camera2D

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
var score = 10
var main_weapon = "dagger"
var secondary_weapon = "blaser"


func _ready():
	interface.initialize(hp_max, score)
#	Autoload.connect("volume_changed", self, "_on_Volume_Changed")
	cam.zoom = Vector2(1.75,1.75)
#	cam.zoom = Vector2(5,5)


#func _physics_process(_delta):
#	pass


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
	if "player_or_enemie" in area:
		if area.player_or_enemie != self.name and dead == false:
			set_hp(hp-area.damage)
			spawn_effect(hit_effect)
			spawn_dmg_indicator(area.damage)
			print("dmg taken", "  ", area.name, self.name)


func _on_player_hp_changed(new_hp):
	interface.change_hp(new_hp)
	if hp == 0:
		emit_signal("died")


# warning-ignore:unused_argument
func _on_player_hp_max_changed(new_hp_max):
	pass # Replace with function body.


