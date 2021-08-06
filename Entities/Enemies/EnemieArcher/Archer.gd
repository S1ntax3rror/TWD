class_name Archer
extends KinematicBody2D

onready var bullet = preload("res://Entities/Weapons/Bullet.tscn")
onready var death_animation = $DeathAnimationPlayer
export var speed = 200
export var bullet_speed = 2000
export var health = 100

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
	
	if health <= 0:
		death()

#Handles beeing hit
func handle_hit():
	health -= 20
	

#Handles Player death
func death():
	set_visible(false)
	death_animation.play("ArchersDeath")
	

#activates enemie if player is close enough
func _on_Vision_body_entered(body):
	if body.name == "player":
		state = "run"

