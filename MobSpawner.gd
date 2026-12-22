extends Node2D

@onready var spellunky = preload("res://Entities/Enemies/spellunky/spellunky.tscn")
@onready var swordman = preload("res://Entities/Enemies/Swordman/Swordman.tscn")
@onready var archer = preload("res://Entities/Enemies/EnemieArcher/EnemyArcher.tscn")
@onready var orb = preload("res://Entities/Items/HealOrb.tscn")
@export var allowed_to_spawn = 0
var number_of_enemies = 3
var enemies = []

func _ready():
	enemies = [spellunky, swordman, archer]
	randomize()
	spawn()

func spawn():
	var spawnnum = randi()%(number_of_enemies*10)
	if spawnnum < 4:
		spawnnum = 0
	elif spawnnum < 18:
		spawnnum = 1
	else:
		spawnnum = 2
	var monster = enemies[spawnnum].instantiate()
#	var monster = orb.instance()
	add_child(monster)
	monster.global_position = self.global_position
	monster.visible = true

	
