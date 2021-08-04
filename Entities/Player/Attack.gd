extends State

var finished = false
onready var timer = $Timer

func enter(_msg := {}) -> void:
	pass

func update(_delta: float) -> void:
	var input_direction_x: float = (
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	)
	var input_direction_y: float = (
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	)

	if Input.is_action_pressed("Attack"):
		fire()

	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.transition_to("Run")
		print("TranToRun")
	if Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
		print("TranToDash")
	if is_equal_approx(input_direction_x, 0.0) and is_equal_approx(input_direction_y, 0.0):
		state_machine.transition_to("Idle")
		print("TranToIdle")

func fire():
	var bullet_instance = owner.bullet.instance()
	bullet_instance.position = owner.get_global_position()
	bullet_instance.rotation_degrees = owner.rotation_degrees
	bullet_instance.apply_impulse(Vector2(), Vector2(owner.bullet_speed,0).rotated(owner.rotation))
	get_tree().get_root().call_deferred("add_child", bullet_instance)
	print("shoooot")
