extends Area2D

var healingvalue = 25

func _on_Area2D_body_entered(body):
	if body.name == "player":
		if body.hp < body.hp_max - healingvalue:
			body.hp += healingvalue
			queue_free()
		elif body.hp >= body.hp_max - healingvalue:
			body.hp = body.hp_max
			queue_free()
