extends State

onready var timer = $Timer

func update(_delta: float) -> void:
	
	if Input.is_action_pressed("Attack"):
		fire()
	#Transitions to the correct state
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.transition_to("Run")
	elif Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
	else:
		state_machine.transition_to("Idle")


func fire():
	#spawn bullet
	var bullet_instance = owner.bullet.instance()
	
	#calc spawn pos
	if owner.direction.x > 0:
		bullet_instance.position.x = owner.get_global_position().x+owner.size/2
	elif owner.direction.x < 0:
		bullet_instance.position.x = owner.get_global_position().x-owner.size/2
	else:
		bullet_instance.position.x = owner.get_global_position().x
	
	if owner.direction.y > 0:
		bullet_instance.position.y = owner.get_global_position().y+owner.size/2
	elif owner.direction.y < 0:
		bullet_instance.position.y = owner.get_global_position().y-owner.size/2
	else:
		bullet_instance.position.y = owner.get_global_position().y
	
	#calc initial rotation
	if owner.direction.x > 0 and owner.direction.y == 0 or owner.direction.x < 0 and owner.direction.y == 0:
		bullet_instance.rotation = deg2rad(0)
	elif owner.direction.x > 0 and owner.direction.y > 0 or owner.direction.x < 0 and owner.direction.y < 0:
		bullet_instance.rotation = deg2rad(45)
	elif owner.direction.x < 0 and owner.direction.y > 0 or owner.direction.x > 0 and owner.direction.y < 0:
		bullet_instance.rotation = deg2rad(-45)
	elif owner.direction.y > 0 and owner.direction.x == 0 or owner.direction.y < 0 and owner.direction.x == 0:
		bullet_instance.rotation = deg2rad(90)
	
	#apply prev. calc to bullet
	bullet_instance.apply_impulse(Vector2(), owner.direction*owner.bullet_speed)
	get_tree().get_root().call_deferred("add_child", bullet_instance)
