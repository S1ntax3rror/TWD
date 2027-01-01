extends "res://resources/Scripts/HitBox.gd"

@export var max_length := 7000
@export var growth_time := 0.1

@onready var casting_particles := $CastingParticles
@onready var collision_particles := $CollisionParticles2D
@onready var beam_particles := $BeamParticles2D
@onready var fill := $Line2D
@onready var raycast = $RayCast2D
@onready var col_shape = $CollisionShape2D
@onready var line_width: float
@onready var laser_sound = $LaserSound

var is_casting := false
var beam_dir: Vector2
var tween: Tween = null

func _ready() -> void:
	set_physics_process(false)
	player_or_enemie = self.name
	damage = 25
	absorbable = false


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
	fill.set_point_position(0, Vector2.ZERO)
	fill.set_point_position(1, cast_point)
	
	collision_particles.emitting = raycast.is_colliding()
	collision_particles.position = cast_point


func appear() -> void:
	fill.visible = true
	tween_width(0, 10, growth_time * 5)


func disappear() -> void:
	tween_width(fill.width, 0, growth_time)


func tween_width(from: float, to: float, duration: float) -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(fill, "width", to, duration).from(from)
