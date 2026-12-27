#Level Generator
extends Node2D

signal path_completed

const STEP_DOWN := [Vector2.LEFT, Vector2.LEFT, Vector2.RIGHT, Vector2.RIGHT, Vector2.DOWN]
const STEP_UP := [Vector2.LEFT, Vector2.LEFT, Vector2.RIGHT, Vector2.RIGHT, Vector2.UP]

@export var Rooms := preload("res://World/Rooms.tscn")
@export var grid_size := Vector2(10,10)

var _rooms: Node2D = null
var _rng := RandomNumberGenerator.new()
var _state := {}
var _horizontal_chance := 0.0
var exportable_worldsize = [0,0]:
	get = worldsize_get
var side_path = {}

@onready var level: TileMapLayer = $Level
@onready var camera: Camera2D = $Camera2D
@onready var timer: Timer = $Timer
@onready var ysort: Node2D = $Objectsorter

func _ready() -> void:
	AL.world_scale.x = grid_size.x
	AL.world_scale.y = grid_size.y
	AL.dungeon_size = grid_size
	_rng.randomize()
	
	_rooms = Rooms.instantiate()
	_horizontal_chance = 1.0 - STEP_DOWN.count(Vector2.DOWN) / float(STEP_DOWN.size())
	
	_setup_camera()

# warning-ignore:unused_argument
func _process(delta):
	if Input.is_action_just_pressed("Generate"):
		_generate_level()

func _setup_camera() -> void:
	var ziu = 2
	var world_size := _grid_to_world(grid_size)
	camera.position = world_size / 2
	var ratio := world_size / Vector2(get_window().size)
	var zoom_max := maxf(ratio.x*2, ratio.y*2) + 1
	camera.zoom = Vector2.ONE / (zoom_max - ziu)


func _generate_level() -> void:
	_reset()
	_update_start_position()
	while _state.offset.y < grid_size.y:
		_update_room_type("down")
		_update_next_position("down")
		_update_counter("down")
	_transition_up()
	while _state.offset.y >= 0:
		_update_room_type("up")
		_update_next_position("up")
		_update_counter("up")
	_update_boss_chamber()
	_set_boss_chamber()
	_set_special_chamber()
	_set_start_room()
	_place_path_rooms()
	_place_side_rooms()


func _reset() -> void:
	level.clear()
	_state = {
		"potential_boss": [], # potential positions of bossroom
		"start_offset": Vector2.ZERO, # position of start_room
		"random_index": -1, # Random index to pick a direction from the STEP constant array from last lesson
		"offset": Vector2.ZERO, # Current position on the grid
		"delta": Vector2.ZERO, # the direction towards which to move on the next step
		"counter": 0, # The number of times the walker moved down without interruption
		"path": [], # The level's unobstructed path
		"empty_cells": {} # Coordinates of the cells we haven't populated yet
	}
	for x in range(grid_size.x):
		for y in range(grid_size.y):
			_state.empty_cells[Vector2(x,y)] = 0
	
	var removeables = get_tree().get_nodes_in_group("remove_on_reset")
	
	for obj in removeables:
		obj.queue_free()

func _transition_up() -> void:
	_update_boss_chamber()
	_state.random_index = -1
	_state.offset = Vector2(_state.start_offset.x+1, _state.start_offset.y)
	_state.counter = 0


#Get startposition at the Top to go downward
func _update_start_position() -> void:
	#var to change start position area
	var div := 5
	var mul := 2
# warning-ignore:narrowing_conversion
# warning-ignore:narrowing_conversion
	var x := _rng.randi_range(grid_size.x/div*mul, grid_size.x - grid_size.x/div*mul)
# warning-ignore:narrowing_conversion
# warning-ignore:narrowing_conversion
	var y := _rng.randi_range(grid_size.y/div*mul, grid_size.y - grid_size.y/div*mul)
	_state.offset = Vector2(x, y)
	_state.start_offset = Vector2(x,y)



func _update_room_type(dir: String) -> void:
	#Update prev room if needed
	var type: int = 0
	if not _state.path.is_empty() and dir == "down":
		var last: Dictionary = _state.path.back()

		if last.type in _rooms.BOTTOM_CLOSED and _state.delta.is_equal_approx(Vector2.DOWN):
			var index := _rng.randi_range(0, _rooms.BOTTOM_OPENED.size() - 1)
			type = _rooms.BOTTOM_OPENED[index]
			if _state.counter > 1:
				type = _rooms.Type.LRTB
			_state.path[-1].type = type
	
	elif not _state.path.is_empty() and dir == "up":
		var last: Dictionary = _state.path.back()
		
		if last.type in _rooms.TOP_CLOSED and _state.delta.is_equal_approx(Vector2.UP):
			var index := _rng.randi_range(0, _rooms.TOP_OPENED.size() - 1)
			type = _rooms.TOP_OPENED[index]
			if _state.counter > 1:
				type = _rooms.Type.LRTB
			_state.path[-1].type = type

	#reset type
	type = 0
	
	#set next roomtype
	if _state.delta.is_equal_approx(Vector2.DOWN):
		type = _rooms.Type.LRT
	elif _state.delta.is_equal_approx(Vector2.UP):
		type = _rooms.Type.LRB
	else:
		type = _rng.randi_range(1, _rooms.Type.size() - 4)

	_state.empty_cells.erase(_state.offset)
	_state.path.push_back({"offset": _state.offset, "type": type})


func _update_next_position(dir: String) -> void:
	if dir == "down":
		_state.random_index = (
			_rng.randi_range(0, STEP_DOWN.size() - 1)
			if _state.random_index < 0
			else _state.random_index
		)
		_state.delta = STEP_DOWN[_state.random_index]
		
		var horizontal_chance := _rng.randf()
		if _state.delta.is_equal_approx(Vector2.LEFT):
			_state.random_index = 0 if _state.offset.x > 1 and horizontal_chance < _horizontal_chance else 4
		elif _state.delta.is_equal_approx(Vector2.RIGHT):
			_state.random_index = 2 if _state.offset.x < grid_size.x - 1 and horizontal_chance < _horizontal_chance else 4
		else:
			if _state.offset.x > 0 and _state.offset.x < grid_size.x - 1:
				_state.random_index = _rng.randi_range(0, 4)
			elif _state.offset.x == 0:
				_state.random_index = 2 if horizontal_chance < _horizontal_chance else 4
			elif _state.offset.x == grid_size.x - 1:
				_state.random_index = 0 if horizontal_chance < _horizontal_chance else 4

		_state.delta = STEP_DOWN[_state.random_index]
		_state.offset += _state.delta

	elif dir == "up":
		_state.random_index = (
			_rng.randi_range(0, STEP_UP.size() - 1)
			if _state.random_index < 0
			else _state.random_index
		)
		_state.delta = STEP_UP[_state.random_index]

		var horizontal_chance := _rng.randf()
		if _state.delta.is_equal_approx(Vector2.LEFT):
			_state.random_index = 0 if _state.offset.x > 1 and horizontal_chance < _horizontal_chance else 4
		elif _state.delta.is_equal_approx(Vector2.RIGHT):
			_state.random_index = 2 if _state.offset.x < grid_size.x - 1 and horizontal_chance < _horizontal_chance else 4
		else:
			if _state.offset.x > 0 and _state.offset.x < grid_size.x - 1:
				_state.random_index = _rng.randi_range(0, 4)
			elif _state.offset.x == 0:
				_state.random_index = 2 if horizontal_chance < _horizontal_chance else 4
			elif _state.offset.x == grid_size.x - 1:
				_state.random_index = 0 if horizontal_chance < _horizontal_chance else 4

		if _state.offset.x - 1 == _state.start_offset.x and _state.offset.y == _state.start_offset.y:
			_state.delta = Vector2.UP
		else:
			_state.delta = STEP_UP[_state.random_index]
		_state.offset += _state.delta
		



func _update_counter(dir: String) -> void:
	if dir == "down":
		_state.counter = (
				_state.counter + 1
				if _state.delta.is_equal_approx(Vector2.DOWN)
				else 0
			)
	elif dir == "up":
		_state.counter = (
				_state.counter + 1
				if _state.delta.is_equal_approx(Vector2.UP)
				else 0
			)

func _update_boss_chamber() -> void:
	_state.potential_boss.push_back(Vector2(_state.path[-2].offset))

func _set_boss_chamber() -> void:
	var up_or_down = _rng.randf()
	if up_or_down < 0.5:
		_state.path[-1].type = _rooms.Type.End
	else:
		for room in _state.path:
			if room.offset == _state.potential_boss[0]:
				room.type = _rooms.Type.End

func _set_special_chamber() -> void:
	var chosen = false
	var room: Dictionary
	var rng_room: int
	while chosen == false:
		rng_room = _rng.randi_range(0,_state.path.size()-1)
		room = _state.path[rng_room]
		if room.offset.x < grid_size.x/3 or room.offset.x > grid_size.x/3*2:
			if room.offset.y < grid_size.y/3 or room.offset.y > grid_size.y/3*2:
				_state.path[rng_room].type = _rooms.Type.Special
				chosen = true

#place start room and update state
func _set_start_room() -> void:
	_state.path[0].type = _rooms.Type.Start


func _place_path_rooms() -> void:
	for path in _state.path:
		await timer.timeout
		_copy_room(path.offset, path.type)
	AL.path = _state.path
	emit_signal("path_completed")


func _place_side_rooms() -> void:
	await self.path_completed
	var rooms_max_index: int = _rooms.Type.size() - 4
	for key in _state.empty_cells:
		var type := _rng.randi_range(0, rooms_max_index)
		_copy_room(key, type)
		side_path[key] = type
	AL.side_path = side_path
	level.update_bitmask_region()


func _copy_room(offset: Vector2, type: int) -> void:
	var world_offset := _grid_to_world(offset)
	var map_offset := _grid_to_map(offset)
	var data: Dictionary = _rooms.get_room_data(type)
	
	for object in data.objects:
		if object.is_in_group("probability=.25"):
			var randval = randf()
			if randval > 0.25:
				object = object.duplicate()
				object.position += world_offset
				object.add_to_group("remove_on_reset")
				ysort.add_child(object)

		elif object.is_in_group("probability=.5"):
			var randval = randf()
			if randval > 0.5:
				object = object.duplicate()
				object.position += world_offset
				object.add_to_group("remove_on_reset")
				ysort.add_child(object)

		elif object.is_in_group("probability=.75"):
			var randval = randf()
			if randval > 0.75:
				object = object.duplicate()
				object.position += world_offset
				object.add_to_group("remove_on_reset")
				ysort.add_child(object)

		else:
			object = object.duplicate()
			object.position += world_offset
			object.add_to_group("remove_on_reset")
			ysort.add_child(object)
	
	for d in data.tilemap:
		level.set_cell(Vector2i(map_offset) + d.offset, d.cell, d.atlas)


func _grid_to_map(vector: Vector2) -> Vector2:
	return _rooms.room_size * vector

func _grid_to_world(vector: Vector2) -> Vector2:
	return _rooms.cell_size * _rooms.room_size * vector


func worldsize_get():
	return _grid_to_world(grid_size)
