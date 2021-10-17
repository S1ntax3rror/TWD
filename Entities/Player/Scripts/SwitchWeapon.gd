extends State

func update(_delta: float) -> void:
	if owner.weapon == owner.main_weapon:
		owner.weapon = "blaster"
		owner.interface.change_weapon("Blaster")
	else:
		owner.weapon = "dagger"
		owner.interface.change_weapon("Dagger")
#	print("triggered")

	#Transitions to the correct state
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.transition_to("Run")
	elif Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
	else:
		state_machine.transition_to("Idle")
