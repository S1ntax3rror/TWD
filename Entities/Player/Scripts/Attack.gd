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
	var weapon_rotation = 0
	get_tree().current_scene.add_child(weapon)
	weapon.global_position = owner.global_position
	#calc rotation
	var horizontal_input_strength = Input.get_action_strength("attack_right") - Input.get_action_strength("attack_left")
	var vertikal_input_strength = Input.get_action_strength("attack_down") - Input.get_action_strength("attack_up")
	weapon_rotation = Vector2(horizontal_input_strength, vertikal_input_strength).angle()
	weapon.rotation = weapon_rotation

