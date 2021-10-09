#Dash.gd
extends State

onready var timer = $DashCooldown
var transition = false

#configure initial variables and start timer
func enter(_msg := {}) -> void:
	transition = false
	timer.start(owner.dash_time)
	owner.velocity = Vector2(100,100)
	owner.dash_sound.play()

#Dash 
func update(_delta: float) -> void:
	owner.velocity = Vector2(owner.dash_range*owner.direction.x, owner.dash_range*owner.direction.y)
	owner.velocity = owner.move_and_slide(owner.velocity, Vector2(0,0))
	if transition:
		state_machine.transition_to("Run")
#		print("TranToRun")

#On timer stop go back to State run
func _on_Timer_timeout():
	transition = true
