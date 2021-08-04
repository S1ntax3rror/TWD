class_name Player
extends KinematicBody2D

onready var bullet = preload("res://Entities/Player/Bullet.tscn")
export var speed = 250
export var dash_range = 1000
export var dash_time = 0.3
export var bullet_speed = 2000
var velocity = Vector2(0,0)
var direction = Vector2(0,0)

func _ready():
	pass

func _physics_process(_delta):
	pass

