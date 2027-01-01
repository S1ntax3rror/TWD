#attack.gd
extends State

const LUNGE_DISTANCE = 90.0
const LUNGE_TIME = 0.08

var lunge_direction = Vector2.ZERO
var lunge_remaining = 0.0


#An attack right after a dash carries the player forward
func enter(_msg := {}) -> void:
	var aim = owner.take_attack()
	fire(owner.weapon, aim)
	lunge_direction = aim
	lunge_remaining = LUNGE_DISTANCE if owner.can_lunge() else 0.0


func update(delta: float) -> void:
	if lunge_remaining > 0 and not owner.dead:
		var step = min(LUNGE_DISTANCE / LUNGE_TIME * delta, lunge_remaining)
		lunge_remaining -= step
		owner.velocity = lunge_direction * step / delta
		owner.move_and_slide()
		if lunge_remaining <= 0:
			owner.velocity = lunge_direction * owner.speed
	else:
		owner.walk(delta)

	#a dash or the next attack can interrupt the lunge
	var next = owner.next_action()
	if next:
		state_machine.transition_to(next)
	elif lunge_remaining <= 0:
		state_machine.transition_to("Run")


func fire(weapon_name: String, aim: Vector2):
	#spawn bullet
	var weapon = null
	if weapon_name == "blaster":
		weapon = owner.blaster.instantiate()
	else:
		weapon = owner.dagger.instantiate()
	weapon.add_to_group("HurtsEnemie")
	weapon.player_or_enemie = owner.name
	get_tree().current_scene.add_child(weapon)
	weapon.rotation = aim.angle()
	weapon.global_position = owner.global_position + Vector2(weapon.size.x/2*aim.x, weapon.size.y/2*aim.y-20)
