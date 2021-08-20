extends "res://resources/HitBox.gd"

onready var timer = $Timer
export var speed = 4000
var player_or_enemie = "player"

func _ready():
	damage = 15

func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta


func destroy():
	queue_free()


func _on_VisibilityNotifier2D_screen_exited():
	timer.start()


func _on_PlayerDagger_body_entered(body):
	if body.name != player_or_enemie:
		queue_free()




func _on_Timer_timeout():
	queue_free()


func _on_VisibilityNotifier2D_screen_entered():
	timer.stop()
	
