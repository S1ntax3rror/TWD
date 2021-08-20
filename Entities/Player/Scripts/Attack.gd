#attack.gd
extends State

onready var timer = $AttackCooldown
var weapon_cooldown: float = 0.2


func update(_delta: float) -> void:
	
	if Input.is_action_pressed("Attack"):
		fire(owner.weapon)

	#Transitions to the correct state
	if Input.is_action_pressed("move_down") or Input.is_action_pressed("move_up") or Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		state_machine.transition_to("Run")
	elif Input.is_action_just_pressed("Dash"):
		state_machine.transition_to("Dash")
	else:
		state_machine.transition_to("Idle")


func fire(weapon_name: String):
	#spawn bullet
	var weapon = null
	if weapon_name == "blaster":
		weapon = owner.blaster.instance()
	else:
		 weapon = owner.dagger.instance()
	var dagger_rotation = 0
	get_tree().current_scene.add_child(weapon)
	weapon.global_position = owner.global_position
	if Input.is_action_pressed("attack_left"):
		print("ture")
		dagger_rotation = Vector2.LEFT.angle()
	elif Input.is_action_pressed("attack_right"):
		dagger_rotation = Vector2.RIGHT.angle()
	elif Input.is_action_pressed("attack_up"):
		dagger_rotation = Vector2.UP.angle()
	elif Input.is_action_pressed("attack_down"):
		dagger_rotation = Vector2.DOWN.angle()
	else:
		dagger_rotation = weapon.global_position.direction_to(owner.get_global_mouse_position()).angle()
	weapon.rotation = dagger_rotation

