extends Node2D

@onready var player = $Navigation2D/player

func _ready():
	$Timer.start()
	await $Timer.timeout
	player.hp = AL.temp_player_health

func _on_AudioStreamPlayer_finished():
	$Navigation2D/AudioStreamPlayer.play()
