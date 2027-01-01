extends State

func update(_delta: float) -> void:
	if owner.weapon == owner.main_weapon:
		owner.weapon = "blaster"
		owner.interface.change_weapon("Blaster")
	else:
		owner.weapon = "dagger"
		owner.interface.change_weapon("Dagger")

	state_machine.transition_to("Run")
