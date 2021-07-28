extends State

var finished = false
onready var timer = $Timer

func enter(_msg := {}) -> void:
	timer.start(owner.dash_time)
	owner.velocity = Vector2(100,100)

func update(_delta: float) -> void:
	owner.velocity = Vector2(owner.dash_range*owner.direction.x, owner.dash_range*owner.direction.y)
	owner.velocity = owner.move_and_slide(owner.velocity, Vector2(0,0))


func _on_Timer_timeout():
	state_machine.transition_to("Run")
	print("TranToRun")
