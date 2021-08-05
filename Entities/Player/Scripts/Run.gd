# Run.gd
extends State


func update(_delta: float) -> void:

	var input_direction_x: float = (
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	)
	var input_direction_y: float = (
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)
	if is_equal_approx(input_direction_x, 0.0) and not is_equal_approx(input_direction_y, 0.0):
		owner.direction.x = 0
	elif input_direction_x < 0:
		owner.direction.x = -1
	elif input_direction_x > 0:
		owner.direction.x = 1

	if is_equal_approx(input_direction_y, 0.0) and not is_equal_approx(input_direction_x, 0.0):
		owner.direction.y = 0
	elif input_direction_y < 0:
		owner.direction.y = -1
	elif input_direction_y > 0:
		owner.direction.y = 1

	owner.velocity.x = owner.speed * input_direction_x
	owner.velocity.y = owner.speed * input_direction_y
	owner.velocity = owner.move_and_slide(owner.velocity, Vector2(0,0))

	if is_equal_approx(input_direction_x, 0.0) and is_equal_approx(input_direction_y, 0.0):
		state_machine.transition_to("Idle")
		print("TranToIdle")
		
	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
		print("TranToDash")
	
	if Input.is_action_just_pressed("Attack"):
		state_machine.transition_to("Attack")
