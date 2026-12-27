extends Control

@onready var bar = $TextureProgressBar
@onready var text = $Counter/Label

func initialize(val, max_val):
	await get_tree().process_frame
	bar.max_value = max_val
	bar.value = val
	var hp_as_string = str(int(bar.value))
	var hp_max_as_string = str(int(bar.max_value))
	text.text = hp_as_string + "/" + hp_max_as_string

func change_hp(value):
	bar.animate_hp_change(value)
	var hp_as_string = str(int(value))
	var hp_max_as_string = str(int(bar.max_value))
	text.text = hp_as_string + "/" + hp_max_as_string

