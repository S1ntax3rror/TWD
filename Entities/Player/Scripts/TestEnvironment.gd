extends Node2D
#onready var orb = preload("res://Entities/Enemies/spellunky/spellunky.tscn")
@onready var player = $player

func _ready():
#	OS.set_window_fullscreen(true)
	AL.test_active = true
#	var monster = orb.instance()
#	add_child(monster)
#	monster.position = player.position


func _physics_process(_delta):
	pass
