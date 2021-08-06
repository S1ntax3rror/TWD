#Dash.gd
extends State

onready var timer = $DashCooldown

#configure initial variables and start timer
func enter(_msg := {}) -> void:
	timer.start(owner.dash_time)
	owner.velocity = Vector2(100,100)

#Dash 
func update(_delta: float) -> void:
	owner.velocity = Vector2(owner.dash_range*owner.direction.x, owner.dash_range*owner.direction.y)
	owner.velocity = owner.move_and_slide(owner.velocity, Vector2(0,0))

#On timer stop go back to State run
func _on_Timer_timeout():
	state_machine.transition_to("Run")
	print("TranToRun")
