	#Rooms.gd
extends Node2D

enum Type { Side, LR, LRB, LRT, LRTB, Start, End, Special }
enum Cell { GROUND }

const BOTTOM_OPENED := [Type.LRB, Type.LRTB]
const BOTTOM_CLOSED := [Type.LR, Type.LRT]
const TOP_OPENED := [Type.LRT, Type.LRTB]
const TOP_CLOSED := [Type.LR, Type.LRB]
const CELL_MAP := {
	Cell.GROUND: {"chance": 1.0, "cell": [[Cell.GROUND]], "size": Vector2.ONE},
}

var room_size := Vector2.ZERO
var cell_size := Vector2.ZERO

var _rng := RandomNumberGenerator.new()

#Initialize Variables
func _notification(what: int) -> void:
	if what == Node.NOTIFICATION_SCENE_INSTANTIATED:
		_rng.randomize()
		var room: TileMapLayer = $Side.get_child(0)
		room_size = room.get_used_rect().size
		cell_size = room.tile_set.tile_size
		AL.dungeon_room_size = room_size
		AL.dungeon_tile_size = cell_size

#Get Childs of Type, Choose a random Child(=room)
func get_room_data(type: int) -> Dictionary:
	var group: Node2D = get_child(type)
	var index := _rng.randi_range(0, group.get_child_count() - 1)
	var room: TileMapLayer = group.get_child(index)
	var data := {"objects": [], "tilemap": []}
	#get all objects inside room
	for object in room.get_children():
		data.objects.push_back(object)
	#get all cells of the Tilemap
	for v in room.get_used_cells():
		var mapping: Dictionary = CELL_MAP[room.get_cell_source_id(v)]
		if _rng.randf() > mapping.chance:
			continue
		for x in range(mapping.size.x):
				for y in range(mapping.size.y):
					data.tilemap.push_back({"offset": v + Vector2i(x, y), "cell": mapping.cell[x][y], "atlas": room.get_cell_atlas_coords(v)})
	return data
