extends Control

onready var KeySelectMenu = $KeySelectMenu
onready var KeyBinds = $KeyBinds
onready var InputMapper = $InputMapper
onready var audiobus = preload("res://default_bus_layout.tres")
onready var Master = $SoundSettings/Master
onready var Music = $SoundSettings/Music
onready var Sound = $SoundSettings/SoundEffect

func _ready():
	Master.value = AL.master_volume
	Music.value = AL.music_volume
	Sound.value = AL.effect_volume
	for button in KeyBinds.get_children():
		button.connect("button_down", self, "_on_Menu_Button_pressed", [button.name])

func _on_Menu_Button_pressed(action_name):
	$Master.play()
	set_process_input(false)
	
	KeySelectMenu.open()
	var key_scancode = yield(KeySelectMenu, "key_selected")
	InputMapper.change_action_key(action_name, key_scancode)
	
	change_lable(action_name, key_scancode)
	
	set_process_input(true)


func _on_Button_pressed():
# warning-ignore:return_value_discarded
	$Master.play()
	yield($Master, "finished")
	get_tree().change_scene("res://Screens/Title_Screen.tscn")


func change_lable(action_name, key_scancode):
	if action_name == "move_left":
		$KeyBinds/move_left/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "move_right":
		$KeyBinds/move_right/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "move_up":
		$KeyBinds/move_up/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "move_down":
		$KeyBinds/move_down/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "attack_left":
		$KeyBinds/attack_left/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "attack_right":
		$KeyBinds/attack_right/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "attack_up":
		$KeyBinds/attack_up/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "attack_down":
		$KeyBinds/attack_down/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "Dash":
		$KeyBinds/Dash/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "Attack":
		$KeyBinds/Attack/Key.text = OS.get_scancode_string(key_scancode)
	elif action_name == "switch_weapon":
		$KeyBinds/switch_weapon/Key.text = OS.get_scancode_string(key_scancode)



func _on_Master_value_changed(value):
	AL.change_volume("master_volume", value)
	$Master.play()
	if value > 0:
		value = 100-value
		value /= -5
		AudioServer.set_bus_mute(0, false)
		AudioServer.set_bus_volume_db(0, value)
		print(AudioServer.get_bus_volume_db(0))
	else:
		AudioServer.set_bus_mute(0, true)


func _on_Music_value_changed(value):
	AL.change_volume("music_volume", value)
	$Music.play()
	if value > 0:
		value = 100-value
		value /= -2
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), false)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)
		print(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music")))
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), true)


func _on_SoundEffect_value_changed(value):
	AL.change_volume("effect_volume", value)
	$Effect.play()
	if value > 0:
		value = 100-value
		value /= -2
		AudioServer.set_bus_mute(1, false)
		AudioServer.set_bus_volume_db(1, value)
		print(AudioServer.get_bus_volume_db(1))
	else:
		AudioServer.set_bus_mute(1, true)


func _on_AudioStreamPlayer_finished():
	$AudioStreamPlayer.play()
