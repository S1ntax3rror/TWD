extends Node2D


#RoomTypes { Side, LR, LRB, LRT, LRTB, Start, End, Special }
@onready var map = $Popup/DrawMinimap
@onready var player_maincon = $Popup/Player_Manicon
@onready var popup = $Popup
var dungeon_size = Vector2.ZERO
var minimap_size = Vector2.ZERO
var ratio = Vector2.ZERO
var minimap_data = {}
var popup_visible = false
var visible_tiles = []
var tile_storage = []

func _ready():
	set_process(false)
	$Timer.start()
	await $Timer.timeout
	
	if AL.test_active:
		set_process(false)

	else:

		for x in AL.side_path:
			minimap_data[x] = AL.side_path[x]
		for x in AL.path:
			minimap_data[x["offset"]] = x["type"]
		for x in minimap_data:
			map.set_cell(Vector2i(x), minimap_data[x], Vector2i.ZERO)
		
		for _x in range(0,10):	#initialize visible_tiles
			var z = []
			for _y in range(0,10):
				z.append(0)
			visible_tiles.append(z)
		
		for x in range(0,10):	#initialize tile_storage
			var z = []
			for y in range(0,10):
				z.append(map.get_cell_source_id(Vector2i(y,x)))
			tile_storage.append(z)
		
		for x in range(0,10):
			for y in range(0,10):
				map.set_cell(Vector2i(x,y), 8, Vector2i.ZERO)
		
		dungeon_size = AL.dungeon_tile_size * AL.dungeon_room_size * AL.dungeon_size
		minimap_size = AL.dungeon_size*Vector2(map.tile_set.tile_size)
		ratio = minimap_size / dungeon_size
		
		set_process(true)

func _process(_delta):
	if Input.is_action_just_pressed("minimap"):
		if popup_visible:
			popup.hide()
			popup_visible = false
		else:
			popup.position = Vector2(1280, 720)/2 - Vector2(map.tile_set.tile_size)*5
			popup.show()
			popup_visible = true
	
	if AL.bossfight_for_minimap:
		visible = false
		set_process(false)
	player_maincon.position = AL.player_pos*ratio
	if map.get_cell_source_id(map.local_to_map(player_maincon.position)) == 8:
		var cell_coords = map.local_to_map(player_maincon.position)
		map.set_cell(cell_coords, tile_storage[cell_coords.y][cell_coords.x], Vector2i.ZERO)
