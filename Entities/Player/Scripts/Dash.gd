#Dash.gd
extends State

const GHOST_INTERVAL = 0.03

var remaining = 0.0
var ghost_timer = 0.0

#Spend a charge and dash where the player is steering, or straight ahead when standing still
func enter(_msg := {}) -> void:
	owner.start_dash()
	remaining = owner.dash_distance
	ghost_timer = 0.0


#Counts distance instead of time, so a dash is equally long at every frame rate
func update(delta: float) -> void:
	owner.keep_dash_protection()
	var step = min(owner.dash_distance / owner.dash_time * delta, remaining)
	remaining -= step
	owner.velocity = owner.direction * step / delta
	owner.move_and_slide()

	ghost_timer -= delta
	if ghost_timer <= 0:
		ghost_timer = GHOST_INTERVAL
		owner.spawn_ghost()

	if remaining <= 0:
		var next = owner.next_action()
		state_machine.transition_to(next if next else "Run")


func exit() -> void:
	owner.finish_dash()
