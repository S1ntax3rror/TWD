extends Node2D

onready var player = $player
onready var level_gen = $LevelGenerator

func _ready():
	var startpos = level_gen._state.start_offset
	var dimension = level_gen._rooms.room_size
	player.position.x = startpos.x*dimension.x*64+dimension.x*64/2
	player.position.y = startpos.y*dimension.y*64+dimension.y*64/2
	print(player.position)
	print(startpos)
	print(dimension)

func _physics_process(delta):
	pass
