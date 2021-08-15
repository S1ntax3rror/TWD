# Died.gd
extends State
onready var timer = $DeathAnimationTimer

func enter(_msg := {}) -> void:
	print("died")


func update(_delta: float) -> void:
	timer.start(1)
	


func _on_player_died():
	owner.spawn_effect(owner.EFFECT_DIED)
	owner.animator.play("Death")
	state_machine.transition_to("Died")
	owner.dead = true
	


func _on_DeathAnimationTimer_timeout():
	owner.animator.stop()
	print("stopped")
