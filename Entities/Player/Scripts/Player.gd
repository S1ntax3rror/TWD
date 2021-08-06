class_name Player
extends KinematicBody2D

onready var bullet = preload("res://Entities/weapons/Bullet.tscn")
onready var animator = $AnimationPlayer
export var speed = 250
export var dash_range = 2000
export var dash_time = 0.15
export var bullet_speed = 5000
var current_animation = "Run_Right"
var velocity = Vector2(0,0)
var direction = Vector2(0,0)
var size = 64

func _ready():
	pass

func _physics_process(_delta):
	pass

