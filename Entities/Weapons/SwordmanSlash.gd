extends "res://resources/Scripts/HitBox.gd"

@onready var slashing_sound = $AudioStreamPlayer2D

var destination : Vector2
var speed = Vector2(15, 15)
var speed2 = Vector2(20, 20)
var start_pos = Vector2.ZERO


func _ready():
	slashing_sound.play()
	damage = 3


func move():
	var dir = start_pos.direction_to(destination)
	global_position += speed*dir


func movelast():
	var dir = global_position.direction_to(destination)
	position += speed2*dir

