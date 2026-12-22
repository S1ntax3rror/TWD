# Run.gd
extends State

func enter(_msg := {}) -> void:
	owner.walk_sound.stream_paused = false

func update(_delta: float) -> void:
	#calculate input direciton
	if owner.walk_sound.is_playing() == false:
		owner.walk_sound.play()
	var input_direction_x: float = (
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	)
	var input_direction_y: float = (
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)

	#calc direcion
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

	#calc true speed and move player
	owner.velocity.x = owner.speed * input_direction_x
	owner.velocity.y = owner.speed * input_direction_y
	owner.set_velocity(owner.velocity)
	owner.set_up_direction(Vector2(0,0))
	owner.move_and_slide()
	owner.velocity = owner.velocity

	#Play correct animation
	if owner.direction.x > 0:
		owner.animator.play("Run_Right")
		owner.current_animation = "Run_Right"
	elif owner.direction.x < 0:
		owner.animator.play("Run_Left")
		owner.current_animation = "Run_Left"
	elif owner.direction.y > 0 or owner.direction.y < 0:

		if owner.current_animation == "Idle_Left":
			owner.animator.play("Run_Left")
			owner.current_animation = "Run_Left"
		else:
			owner.animator.play("Run_Right")
			owner.current_animation = "Run_Right"


	#check if Transition is needed
	if is_equal_approx(owner.velocity.x, 0.0) and is_equal_approx(owner.velocity.y, 0.0):
		state_machine.transition_to("Idle")
#		print("TranToIdle")

	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
#		print("TranToDash")

	if Input.is_action_just_pressed("Attack") or Input.is_action_just_pressed("attack_down") or Input.is_action_just_pressed("attack_up") or Input.is_action_just_pressed("attack_left") or Input.is_action_just_pressed("attack_right"):
		state_machine.transition_to("Attack")
	
	if Input.is_action_just_pressed("switch_weapon"):
		state_machine.transition_to("SwitchWeapon")

	if owner.dead == true:
		state_machine.transition_to("Died")
