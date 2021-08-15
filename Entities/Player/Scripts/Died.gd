# Died.gd
extends State
onready var timer = $DeathAnimationTimer

var finished = false

func enter(_msg := {}) -> void:
	print("died")


func update(_delta: float) -> void:
	timer.start(1)


func _on_player_died():
	owner.spawn_effect(owner.EFFECT_DIED)
	owner.animator.play("Death")
	owner.dead = true
	


func _on_DeathAnimationTimer_timeout():
	owner.animator.stop()
	print("stopped")
