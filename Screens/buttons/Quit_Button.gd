extends Button


func _on_Quit_pressed():
	$Master.play()
	await $Master.finished
	get_tree().quit()
