extends RigidBody2D

onready var timer: Timer = $CoolTimer

func _ready():
	gravity_scale = 0
	timer.start(0.2)


func _on_CoolTimer_timeout():
	queue_free()


#If bullet hits body --> remove bullet
#Call handle_hit on that body (if method exists)
func _on_Area2D_body_entered(body):
	if body.has_method("handle_hit"):
		body.handle_hit()
	if body.name != "player":
		queue_free()
