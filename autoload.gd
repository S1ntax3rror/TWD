extends Node
@onready var healing = preload("res://Entities/Items/HealOrb.tscn")
signal volume_changed (type)

func _ready():
	randomize()
#Boss
var bossfight_for_minimap = false
var shield_minions_alive = 0
var shield_used = false
var boss_death = false
var bossfight = false
var temp_player_health = 250

#portal
var portal_avaiable = false
var bossplane = false

#dungeon
var first_room = true

#Dmg calc
func calc_dmg(dmg: float, shield: float):
	dmg = dmg - dmg * shield
	return dmg

#settings
var master_volume = 100
var effect_volume = 100
var music_volume = 100

func change_volume(type, value):
	if type == "master_volume":
		master_volume = value
		emit_signal("volume_changed", type)
	elif type == "effect_volume":
		effect_volume = value
		emit_signal("volume_changed", type)
	elif type == "music_volume":
		music_volume = value
		emit_signal("volume_changed", type)


func _on_AudioStreamPlayer_finished():
	$AudioStreamPlayer.play()


#EndScreen
var enemiesslain = 0
var boss_slain = false
var win = false
var objects_destroied = 0
var score = 0
var time = 0

#player
var score_active = false


func reload():
	shield_minions_alive = 0
	shield_used = false
	boss_death = false
	bossfight = false

#portal
	portal_avaiable = false
	bossplane = false

#dungeon
	first_room = true

#EndScreen
	enemiesslain = 0
	boss_slain = false
	win = false
	objects_destroied = 0
	score = 0
	time = 0

#player
	score_active = false

#minimap
var world_size = Vector2.ZERO
var path = {}
var side_path = {}
var world_scale = Vector2.ZERO
var dungeon_tile_size = Vector2.ZERO
var dungeon_room_size = Vector2.ZERO
var dungeon_size = Vector2.ZERO
var player_pos = Vector2.ZERO
var test_active = false

func spawn_item(pos):
	var spawn_prob = 0.1
	var gen_prob = randf()
	if gen_prob < spawn_prob:
		spawn_healing_orb(pos)

func spawn_healing_orb(pos):
	var heal_amount = 5+25*randf()
	var orb = healing.instantiate()
	orb.healingvalue = heal_amount
	orb.global_position = pos
	#called from physics callbacks, so the area may only be added afterwards
	get_tree().get_root().add_child.call_deferred(orb)
