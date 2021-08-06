# Died.gd
extends State


func enter(_msg := {}) -> void:
	pass


func update(_delta: float) -> void:
	pass


func _on_player_died():
	owner.spawn_effect(owner.EFFECT_DIED)
	owner.queue_free()
