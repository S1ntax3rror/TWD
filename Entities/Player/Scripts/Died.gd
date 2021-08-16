# Died.gd
extends State
onready var timer = $DeathAnimationTimer

var finished = false

func enter(_msg := {}) -> void:
	print("died")
	owner.spawn_effect(owner.EFFECT_DIED)
	owner.animator.play("Death")
	timer.start(1)
	owner.rotation = 0

func update(_delta: float) -> void:
	if Input.is_action_pressed("revive") and timer.is_stopped():
		owner.dead = false
		owner.set_hp(owner.hp_max)
		print(owner.hp)
		owner.animator.play("Idle_Left")
		state_machine.transition_to("Idle")


func _on_player_died():
	owner.dead = true
	


func _on_DeathAnimationTimer_timeout():
	owner.animator.stop()
	print("stopped")
