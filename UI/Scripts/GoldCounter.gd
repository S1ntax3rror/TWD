extends NinePatchRect

onready var label = $Label
var gold = 100

func _ready():
	pass


func change_gold(value: int):
	gold += value
	label.text = gold as String

