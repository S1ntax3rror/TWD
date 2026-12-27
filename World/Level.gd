extends TileMapLayer

#Which tile to draw for each combination of neighbours, taken from the Godot 3 autotile.
#Bits: 1=top left, 2=top, 4=top right, 8=left, 16=centre, 32=right, 64=bottom left, 128=bottom, 256=bottom right
const AUTOTILE := {
	432: Vector2i(0, 0), 438: Vector2i(0, 1), 54: Vector2i(0, 2),
	504: Vector2i(1, 0), 511: Vector2i(1, 8), 63: Vector2i(1, 2),
	216: Vector2i(2, 0), 219: Vector2i(2, 1), 27: Vector2i(2, 2),
	510: Vector2i(3, 0), 447: Vector2i(3, 1), 507: Vector2i(4, 0), 255: Vector2i(4, 1),
	187: Vector2i(0, 7), 251: Vector2i(0, 8), 250: Vector2i(0, 9),
	191: Vector2i(1, 7), 506: Vector2i(1, 9),
	190: Vector2i(2, 7), 446: Vector2i(2, 8), 442: Vector2i(2, 9),
}
const AUTOTILE_FALLBACK := Vector2i(0, 0)


func get_cell_info(coords: Vector2):
	return get_cell_source_id(Vector2i(coords))


func update_bitmask_region() -> void:
	for cell in get_used_cells():
		set_cell(cell, get_cell_source_id(cell), AUTOTILE.get(get_bitmask(cell), AUTOTILE_FALLBACK))


func get_bitmask(cell: Vector2i) -> int:
	var top := has_cell(cell + Vector2i.UP)
	var left := has_cell(cell + Vector2i.LEFT)
	var right := has_cell(cell + Vector2i.RIGHT)
	var bottom := has_cell(cell + Vector2i.DOWN)
	var mask := 16
	if top: mask |= 2
	if left: mask |= 8
	if right: mask |= 32
	if bottom: mask |= 128
	#corners only count when both sides next to them are filled
	if top and left and has_cell(cell + Vector2i(-1, -1)): mask |= 1
	if top and right and has_cell(cell + Vector2i(1, -1)): mask |= 4
	if bottom and left and has_cell(cell + Vector2i(-1, 1)): mask |= 64
	if bottom and right and has_cell(cell + Vector2i(1, 1)): mask |= 256
	return mask


func has_cell(cell: Vector2i) -> bool:
	return get_cell_source_id(cell) != -1
