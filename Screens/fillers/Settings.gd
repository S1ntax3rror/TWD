extends Control

const PATH : String = "user://"

@onready var KeySelectMenu = $KeySelectMenu
@onready var KeyBinds = $KeyBinds
@onready var InputMapper = $InputMapper
@onready var audiobus = preload("res://default_bus_layout.tres")
@onready var Master = $SoundSettings/Master
@onready var Music = $SoundSettings/Music
@onready var Sound = $SoundSettings/SoundEffect

var save_var_settings = {
	"master_volume" : 0,
	"effect_volume" : 0,
	"music_volume" : 0,
	"hotkeys" : {}
}

var save_key_settings = {
	"move_left" : OS.find_keycode_from_string("a"),
	"move_right" : OS.find_keycode_from_string("d"),
	"move_up" : OS.find_keycode_from_string("w"),
	"move_down" : OS.find_keycode_from_string("s"),
	
	"attack_left" : OS.find_keycode_from_string("left"),
	"attack_right" : OS.find_keycode_from_string("right"),
	"attack_up" : OS.find_keycode_from_string("up"),
	"attack_down" : OS.find_keycode_from_string("down"),
	
	"Dash" : OS.find_keycode_from_string("space"),
	"switch_weapon" : OS.find_keycode_from_string("q")
}

var loaded_sound_settings = {}
var loaded_key_settings = {}

func _ready():
	load_from_file()
	for button in KeyBinds.get_children():
		button.connect("button_down", Callable(self, "_on_Menu_Button_pressed").bind(button.name))

func _process(delta):
	if Input.is_action_pressed("exit"):
		_on_Button_pressed()

func update_sound_settings():
	AL.master_volume = loaded_sound_settings["master_volume"]
	AL.music_volume = loaded_sound_settings["music_volume"]
	AL.effect_volume = loaded_sound_settings["effect_volume"]
	$SoundSettings/Master.value = AL.master_volume
	$SoundSettings/Music.value = AL.music_volume
	$SoundSettings/SoundEffect.value = AL.effect_volume


func update_hotkey_settings():
	for action_name in loaded_key_settings:
		var key_scancode = loaded_key_settings[action_name]
		change_lable(action_name, loaded_key_settings[action_name])
		InputMapper.change_action_key(action_name, key_scancode)
	save_key_settings = loaded_key_settings


func change_lable(action_name, key_scancode):
	var prefix = "KeyBinds/"
	var sufix = "/Key"
	var action_path = prefix + action_name + sufix
	get_node(action_path).text = OS.get_keycode_string(key_scancode)


func save_to_file():
	var save_file = File.new()
	save_file.open("user://settings.txt", File.WRITE_READ)
	save_var_settings["master_volume"] = AL.master_volume
	save_var_settings["effect_volume"] = AL.effect_volume
	save_var_settings["music_volume"] = AL.music_volume
	save_file.store_var(save_var_settings)
	for action_name in save_key_settings:
		var prefix = "KeyBinds/"
		var sufix = "/Key"
		var action_path = prefix + action_name + sufix
		save_key_settings[action_name] = OS.find_keycode_from_string(get_node(action_path).text)

	save_file.store_var(save_key_settings)
	save_file.close()


func load_from_file():
	var load_file = File.new()
	if load_file.file_exists("user://settings.txt"):
		load_file.open("user://settings.txt", File.READ)
		loaded_sound_settings = load_file.get_var()
		update_sound_settings()
		
		loaded_key_settings = load_file.get_var()
		
		update_hotkey_settings()
		
		load_file.close()


func _on_Menu_Button_pressed(action_name):
	$Master.play()
	set_process_input(false)
	KeySelectMenu.open()
	var key_scancode = await KeySelectMenu.key_selected
	InputMapper.change_action_key(action_name, key_scancode)
	change_lable(action_name, key_scancode)
	set_process_input(true)


func _on_Button_pressed():
# warning-ignore:return_value_discarded
	save_to_file()
	set_process(false)
	$Master.play()
	await $Master.finished
	get_tree().change_scene_to_file("res://Screens/Title_Screen.tscn")


func _on_Master_value_changed(value):
	AL.change_volume("master_volume", value)
	$Master.play()
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(0, false)
		AudioServer.set_bus_volume_db(0, value)
	else:
		AudioServer.set_bus_mute(0, true)


func _on_Music_value_changed(value):
	AL.change_volume("music_volume", value)
	$Music.play()
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), false)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), true)


func _on_SoundEffect_value_changed(value):
	AL.change_volume("effect_volume", value)
	$Effect.play()
	if value > 0:
		value = calc_amplitude(value)
		AudioServer.set_bus_mute(1, false)
		AudioServer.set_bus_volume_db(1, value)
	else:
		AudioServer.set_bus_mute(1, true)


func calc_amplitude(value):
	value = 100-value
	value /= -2
	return value
	


func _on_AudioStreamPlayer_finished():
	$AudioStreamPlayer.play()

