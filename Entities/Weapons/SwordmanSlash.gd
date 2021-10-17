extends "res://resources/Scripts/HitBox.gd"

onready var slashing_sound = $AudioStreamPlayer2D

var destination : Vector2
var speed = Vector2(25, 25)
var speed2 = Vector2(10, 10)


func _ready():
	slashing_sound.play()
	damage = 3


func move():
	var dir = global_position.direction_to(destination)
	position += speed*dir


func movelast():
	var dir = global_position.direction_to(destination)
	position += speed2*dir


func _on_SwordmanSlash_area_entered(area):
	monitorable = false
	monitoring = false
