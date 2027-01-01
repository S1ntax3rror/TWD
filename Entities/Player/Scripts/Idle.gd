# Idle.gd
extends State

#Set speed to 0
func enter(_msg := {}) -> void:
	owner.velocity = Vector2.ZERO
	owner.walk_sound.stream_paused = true
	owner.play_facing("Idle")


func update(_delta: float) -> void:
	var next = owner.next_action()
	if next:
		state_machine.transition_to(next)
	elif owner.move_input() != Vector2.ZERO:
		state_machine.transition_to("Run")
