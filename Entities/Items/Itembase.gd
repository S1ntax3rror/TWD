extends Area2D



func _on_Area2D_body_entered(body):
	if body.name == "player":
		if body.hp < body.maxhp - 25:
			body.hp += 25
		elif body.hp < body.max_hp:
			body.hp = body.max_hp
		else:
			print("full")
