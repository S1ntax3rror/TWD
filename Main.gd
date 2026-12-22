
extends Node2D

@onready var player = $LevelGenerator/player
@onready var level_gen = $LevelGenerator
var boss_level = preload("res://World/Bossplane.tscn")

func _ready():
	AL.reload()
	Engine.set_target_fps(Engine.get_physics_ticks_per_second())
	
	level_gen._generate_level()
	
	AL.time = 0
	
	var startpos = level_gen._state.start_offset
	var dimension = level_gen._rooms.room_size
	player.position.x = startpos.x*dimension.x*64+dimension.x*64/2
	player.position.y = startpos.y*dimension.y*64+dimension.y*64/2
	await get_tree().idle_frame
	
	
func _process(delta):
	AL.time += delta


func _physics_process(_delta):
	if AL.bossplane == true:
		get_tree().change_scene_to_file("res://World/Bossplane.tscn")


func _on_DungeonMusic_finished():
	$DungeonMusic.play()


func _on_Timer_timeout():
	AL.score_active = true
	player.interface.score_update(0)
	player.scoresteal.score = 0
	AL.objects_destroied = 0
	AL.enemiesslain = 0
	AL.boss_slain = false
