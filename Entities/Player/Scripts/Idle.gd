# Idle.gd
extends State


func enter(_msg := {}) -> void:
	owner.velocity = Vector2.ZERO


func update(_delta: float) -> void:
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
		state_machine.transition_to("Run")
		print("TranToRun")
	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
		print("TranToDash")
