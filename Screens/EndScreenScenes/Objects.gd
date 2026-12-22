extends Label

@onready var val = $Value

func change_value(value):
	val.text = String(value)
