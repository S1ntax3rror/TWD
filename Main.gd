extends Node2D

onready var player = $LevelGenerator/player
onready var level_gen = $LevelGenerator
var boss_level = preload("res://World/Bossplane.tscn")

func _ready():
#	var screen := OS.get_screen_size()
#	OS.set_window_size(screen)
#	OS.set_window_position(Vector2(0,0))
#	OS.set_window_fullscreen(true)
	AL.reload()
	Engine.set_target_fps(Engine.get_iterations_per_second())
#	OS.set_borderless_window(true)
	
	level_gen._generate_level()
	
	AL.time = 0
	
	var startpos = level_gen._state.start_offset
	var dimension = level_gen._rooms.room_size
	player.position.x = startpos.x*dimension.x*64+dimension.x*64/2
	player.position.y = startpos.y*dimension.y*64+dimension.y*64/2
	
	
func _process(delta):
	AL.time += delta


func _physics_process(_delta):
	if AL.bossplane == true:
		AL.bossplane = false
		AL.bossfight = true
		level_gen._reset()
		var new_plane = boss_level.instance()
		get_tree().current_scene.add_child(new_plane)
		player.global_position = get_tree().get_nodes_in_group("Player_spawn")[0].global_position
		print(get_tree().get_nodes_in_group("Player_spawn")[0])
		


func _on_DungeonMusic_finished():
	$DungeonMusic.play()


func _on_Timer_timeout():
	AL.score_active = true
	player.interface.score_update(0)
	player.scoresteal.score = 0
	AL.objects_destroied = 0
	AL.enemiesslain = 0
	AL.boss_slain = false
