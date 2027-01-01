# Run.gd
extends State

func enter(_msg := {}) -> void:
	owner.walk_sound.stream_paused = false


func update(delta: float) -> void:
	if owner.walk_sound.is_playing() == false:
		owner.walk_sound.play()

	owner.walk(delta)
	owner.play_facing("Run")

	var next = owner.next_action()
	if next:
		state_machine.transition_to(next)
	elif owner.move_input() == Vector2.ZERO and owner.velocity.is_zero_approx():
		state_machine.transition_to("Idle")
