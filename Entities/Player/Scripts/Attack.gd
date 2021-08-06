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


func fire(weapon: String):
	#spawn bullet
	if weapon == "dagger":
		print("good")
		var dagger = owner.dagger.instance()
		get_tree().current_scene.add_child(dagger)
		dagger.global_position = owner.global_position
		
		var dagger_rotation = dagger.global_position.direction_to(owner.get_global_mouse_position()).angle()
		dagger.rotation = dagger_rotation

