extends Node2D

onready var player = $player
onready var level_gen = $Navigation2D/LevelGenerator

func _ready():
#	var screen := OS.get_screen_size()
#	OS.set_window_size(screen)
#	OS.set_window_position(Vector2(0,0))
	OS.set_window_fullscreen(true)
#	OS.set_borderless_window(true)
	
	var startpos = level_gen._state.start_offset
	var dimension = level_gen._rooms.room_size
	player.position.x = startpos.x*dimension.x*64+dimension.x*64/2
	player.position.y = startpos.y*dimension.y*64+dimension.y*64/2
	

func _physics_process(_delta):
	pass
