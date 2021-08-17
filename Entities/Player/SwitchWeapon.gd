extends State

func update(_delta: float) -> void:
	
	owner.weapon = "blaster"
	print("triggered")

	#Transitions to the correct state
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.transition_to("Run")
	elif Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
	else:
		state_machine.transition_to("Idle")
