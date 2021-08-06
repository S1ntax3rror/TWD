extends "res://resources/HitBox.gd"

export var speed = 2000

func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta


func destroy():
	queue_free()


func _on_VisibilityNotifier2D_screen_exited():
	queue_free()


func _on_PlayerDagger_body_entered(body):
	if body.name != "player":
		queue_free()
