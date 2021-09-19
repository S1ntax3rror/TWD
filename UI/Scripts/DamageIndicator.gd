extends Node2D

onready var label: Label = $Label

export var SPEED: int = 30
export var FRICTION: int = 15
var SHIFT_DIRECTION: Vector2 = Vector2.ZERO

func _ready():
	SHIFT_DIRECTION = Vector2(rand_range(-1,1), rand_range(-1,1))

func _process(delta):
	global_position += SPEED*SHIFT_DIRECTION*delta
# warning-ignore:narrowing_conversion
	SPEED = max(SPEED - FRICTION*delta, 0)
