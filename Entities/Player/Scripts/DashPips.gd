# Shows the dash charges under the player while they are not full
extends Node2D

const PIP = Vector2(16, 5)
const SINGLE_PIP = Vector2(44, 5) # used while the player has only one dash
const GAP = 4.0


func _process(_delta: float) -> void:
	visible = owner.dash_charges < owner.max_dash_charges and not owner.dead
	if visible:
		queue_redraw()


func _draw() -> void:
	var pip = SINGLE_PIP if owner.max_dash_charges == 1 else PIP
	var width = owner.max_dash_charges * (pip.x + GAP) - GAP
	for i in owner.max_dash_charges:
		var pos = Vector2(i * (pip.x + GAP) - width / 2, 0)
		var filled = 1.0 if i < owner.dash_charges else 0.0
		if i == owner.dash_charges:
			filled = owner.dash_recharge / owner.dash_recharge_time
		draw_rect(Rect2(pos, pip), Color(0, 0, 0, 0.6))
		draw_rect(Rect2(pos, Vector2(pip.x * filled, pip.y)), Color(0.5, 0.9, 1) if filled == 1.0 else Color(0.35, 0.5, 0.6))
