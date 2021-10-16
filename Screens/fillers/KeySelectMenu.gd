extends Panel

signal key_selected (key_scancode)
signal key_pressed (key)

func _ready():
	pass


func _input(event):
	if event is InputEventKey:
		emit_signal("key_pressed", event.scancode)
	if event is InputEventMouseButton:
		pass

func open():
	show()
	var key = yield(self, "key_pressed")
	emit_signal("key_selected", key)
	hide()
