extends HBoxContainer

onready var bar = $TextureProgress
onready var text = $Counter/Label

func _ready():
	yield(get_tree(), "idle_frame")
	bar.value = 100
	bar.max_value = 100
	var hp_as_string = bar.value as String
	var hp_max_as_string = bar.max_value as String
	text.text = hp_as_string + "/" + hp_max_as_string

func change_hp(value):
	bar.animate_hp_change(value)
	var hp_as_string = value as String
	var hp_max_as_string = bar.max_value as String
	text.text = hp_as_string + "/" + hp_max_as_string
