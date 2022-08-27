extends TileMap


func get_cell_info(coords: Vector2):
	return get_cell(coords.x, coords.y) 
