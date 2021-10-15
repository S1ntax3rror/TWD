extends NinePatchRect

onready var label = $box/Label

var score = 0

func _ready():
	pass


func change_score(value: int):
	score += value
	label.text = score as String

