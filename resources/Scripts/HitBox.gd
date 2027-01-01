extends Area2D

@export var damage: int = 10
var player_or_enemie = self.name
#Can the player absorb this attack by dashing through it?
var absorbable = true


func absorb():
	set_deferred("monitorable", false)
	hide()
