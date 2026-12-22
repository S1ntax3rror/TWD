extends "res://resources/Scripts/HitBox.gd"

@export var max_length := 7000
@export var growth_time := 0.1

@onready var casting_particles := $CastingParticles
@onready var collision_particles := $CollisionParticles2D
@onready var beam_particles := $BeamParticles2D
@onready var fill := $Line2D
@onready var tween := $Tween
@onready var raycast = $RayCast2D
@onready var col_shape = $CollisionShape2D
@onready var line_width: float
@onready var laser_sound = $LaserSound

var is_casting := false
var beam_dir: Vector2

func _ready() -> void:
	set_physics_process(false)
	player_or_enemie = self.name
	damage = 25


#func _unhandled_input(event: InputEvent):
#	if event is InputEventMouseButton:
#		self.is_casting = event.pressed


func _physics_process(_delta) -> void:
	cast_beam(beam_dir)


func set_is_casting(cast: bool) -> void:
	#cast beam and dispawn beam
	is_casting = cast
	
	if is_casting:
		appear()
	else:
		disappear()
	
	set_physics_process(is_casting)
	
	col_shape.disabled = not is_casting
	
	collision_particles.emitting = is_casting
	casting_particles.emitting = is_casting


func cast_beam(dir: Vector2) -> void:
	beam_dir = dir
	raycast.target_position = dir * max_length
	var cast_point = raycast.target_position
	# Required, the raycast's collisions update one frame after moving otherwise, making the laser
	# overshoot the collision point.
	raycast.force_raycast_update()
	if raycast.is_colliding():
		cast_point = to_local(raycast.get_collision_point())
		collision_particles.process_material.direction = Vector3(dir.x*-1, dir.y*-1, 0)
	
	col_shape.position = cast_point
	fill.points[0] = Vector2.ZERO
	fill.points[1] = cast_point
	
	collision_particles.emitting = raycast.is_colliding()
	collision_particles.position = cast_point


func appear() -> void:
	fill.visible = true
	if tween.is_active():
		tween.stop_all()
	fill.width = 10
	tween.interpolate_property(fill, "width", 0, fill.width, growth_time * 5)
	tween.start()


func disappear() -> void:
	if tween.is_active():
		tween.stop_all()
	tween.interpolate_property(fill, "width", fill.width, 0, growth_time)
	tween.start()
