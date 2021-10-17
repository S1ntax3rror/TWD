extends Control

var scene_path_to_load

func _ready():
	OS.window_fullscreen = true
	$Buttons/Start_Game_Button.grab_focus()
	for button in $Buttons.get_children():
		if button.name != "Quit":
			button.connect("pressed", self, "_on_Button_pressed", [button.scene_to_load])

func _on_Button_pressed(scene_to_load):
	$Master.play()
	scene_path_to_load = scene_to_load
	$FadeIn.show()
	$FadeIn.fade_in()
	if $Master.playing:
		yield($Master, "finished")

func _on_FadeIn_fade_finished():
# warning-ignore:return_value_discarded
	get_tree().change_scene(scene_path_to_load)


func _on_TitleMusic_finished():
	$TitleMusic.play()
