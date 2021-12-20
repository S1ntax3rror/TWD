extends Node2D

onready var map = $DrawMinimap
onready var camera = $Camera2D
#enum Type { Side, LR, LRB, LRT, LRTB, Start, End, Special }

func _ready():
	$Timer.start()
	yield($Timer, "timeout")
	for x in AL.side_path:
		map.set_cellv(x, AL.side_path[x])
	for x in AL.path:
		map.set_cellv(x["offset"], x["type"])
	camera.position = Vector2(5*16,5*16)
	camera.zoom = Vector2(.2,.2)
#	camera.position = AL.world_scale/2
	
