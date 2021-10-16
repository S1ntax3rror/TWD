extends Button


func _on_Quit_pressed():
	$Master.play()
	yield($Master, "finished")
	get_tree().quit()
