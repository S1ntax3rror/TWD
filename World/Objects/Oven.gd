extends "res://World/Objects/StaticObjectBase.gd"

@onready var ani = $Anim

@export var burning : bool = true

func _ready():
	if burning:
		ani.play("Burning")
	else:
		ani.play("Off")
