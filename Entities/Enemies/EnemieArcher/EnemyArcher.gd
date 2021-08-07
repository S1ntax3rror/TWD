extends EnemyBase


func _process(delta):
	if state == "idle":
		pass
	elif state == "run":
		move(velocity)
	elif state == "attack":
		pass
	
	if hp <= 0:
		death()
