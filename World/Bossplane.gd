extends YSort


func _on_AudioStreamPlayer_finished():
	$Navigation2D/AudioStreamPlayer.play()
