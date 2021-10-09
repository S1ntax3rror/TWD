# Idle.gd
extends State

#Set speed to 0
func enter(_msg := {}) -> void:
	owner.velocity = Vector2.ZERO
	owner.walk_sound.stream_paused = true


func update(_delta: float) -> void:
	#play Idle Animation
	if owner.current_animation == "Run_Right":
		owner.animator.play("Idle_Right")
		owner.current_animation = "Idle_Right"
	elif owner.current_animation == "Run_Left":
		owner.animator.play("Idle_Left")
		owner.current_animation = "Idle_Left"
	
	#Wait for Input, transition to state
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_down"):
		state_machine.transition_to("Run")
#		print("TranToRun")
	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
#		print("TranToDash")
	if Input.is_action_just_pressed("Attack") or Input.is_action_just_pressed("attack_down") or Input.is_action_just_pressed("attack_up") or Input.is_action_just_pressed("attack_left") or Input.is_action_just_pressed("attack_right"):
		state_machine.transition_to("Attack")
	if Input.is_action_just_pressed("switch_weapon"):
		state_machine.transition_to("SwitchWeapon")
	if owner.dead == true:
		state_machine.transition_to("Died")
#		print("TransitionToDead")
