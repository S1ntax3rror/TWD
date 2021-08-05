extends Node2D

onready var player = $player
onready var enemy = $Archer
onready var level_gen = $LevelGenerator

func _ready():
	var startpos = level_gen._state.start_offset
	var dimension = level_gen._rooms.room_size
	player.position.x = startpos.x*dimension.x*64+dimension.x*64/2
	player.position.y = startpos.y*dimension.y*64+dimension.y*64/2
	enemy.position.x = startpos.x*dimension.x*64+dimension.x*64/2+64
	enemy.position.y = startpos.x*dimension.x*64+dimension.x*64/2+64
	

func _physics_process(delta):
	pass
