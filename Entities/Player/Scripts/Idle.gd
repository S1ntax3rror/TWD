# Idle.gd
extends State


func enter(_msg := {}) -> void:
	owner.velocity = Vector2.ZERO


func update(_delta: float) -> void:
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_down"):
		state_machine.transition_to("Run")
		print("TranToRun")
	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
		print("TranToDash")
	if Input.is_action_just_pressed("Attack"):
		state_machine.transition_to("Attack")
