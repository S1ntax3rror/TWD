extends Control

var scene_path_to_load
var loaded_sound_settings = {}
var loaded_key_settings = {}

func _ready():
	AudioServer.set_bus_mute(0, true)
	AudioServer.set_bus_mute(1, true)
	AudioServer.set_bus_mute(2, true)
	load_from_file()
	get_window().mode = Window.MODE_EXCLUSIVE_FULLSCREEN if (true) else Window.MODE_WINDOWED
	$Buttons/Start_Game_Button.grab_focus()
	for button in $Buttons.get_children():
		if button.name != "Quit":
			button.connect("pressed", Callable(self, "_on_Button_pressed").bind(button.scene_to_load))

func _on_Button_pressed(scene_to_load):
	$Master.play()
	scene_path_to_load = scene_to_load
	$FadeIn.show()
	$FadeIn.fade_in()
	if $Master.playing:
		await $Master.finished

func _on_FadeIn_fade_finished():
# warning-ignore:return_value_discarded
	get_tree().change_scene_to_file(scene_path_to_load)


func _on_TitleMusic_finished():
	$TitleMusic.play()

func load_from_file():
	var load_file = File.new()
	if load_file.file_exists("user://settings.txt"):
		load_file.open("user://settings.txt", File.READ)
		loaded_sound_settings = load_file.get_var()
		update_sound_settings()
		
#		loaded_key_settings = load_file.get_var()
#
#		update_hotkey_settings()
		
		load_file.close()

func update_sound_settings():
	AL.master_volume = loaded_sound_settings["master_volume"]
	AL.music_volume = loaded_sound_settings["music_volume"]
	AL.effect_volume = loaded_sound_settings["effect_volume"]
	
	#set mastervolume audioserver
	var value = AL.master_volume
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(0, false)
		AudioServer.set_bus_volume_db(0, value)
	else:
		AudioServer.set_bus_mute(0, true)

	#set effectvolume audioserver
	value = AL.effect_volume
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(1, false)
		AudioServer.set_bus_volume_db(1, value)
	else:
		AudioServer.set_bus_mute(1, true)

	#set musicvolume audioserver
	value = AL.music_volume
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), false)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), true)

func calc_amplitude(value):
	value = 100-value
	value /= -2
	return value
