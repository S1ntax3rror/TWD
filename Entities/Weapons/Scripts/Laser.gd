extends RayCast2D

@export var max_length := 7000
@export var growth_time := 0.1

@onready var casting_particles := $CastingParticles2D
@onready var collision_particles := $CollisionParticles2D
@onready var beam_particles := $BeamParticles2D
@onready var fill := $FillLine2D
@onready var line_width: float = fill.width
@onready var hit_box = $HitBox

var is_casting := false: set = set_is_casting
var beam_dir: Vector2
var tween: Tween = null

func _ready() -> void:
	set_physics_process(false)
	hit_box.player_or_enemie = self.name


#func _unhandled_input(event: InputEvent):
#	if event is InputEventMouseButton:
#		self.is_casting = event.pressed


func _physics_process(delta: float) -> void:
	cast_beam(beam_dir)


func set_is_casting(cast: bool) -> void:
	is_casting = cast
	if is_casting:
		target_position = Vector2.ZERO
		fill.set_point_position(1, target_position)
		appear()
	else:
		
		disappear()
	
	set_physics_process(is_casting)
	collision_particles.emitting = is_casting
#	beam_particles.emitting = is_casting
	casting_particles.emitting = is_casting


func cast_beam(dir: Vector2) -> void:
	beam_dir = dir
	target_position = Vector2(1,1) * dir * max_length
	var cast_point := target_position
	# Required, the raycast's collisions update one frame after moving otherwise, making the laser
	# overshoot the collision point.
	force_raycast_update()
	if is_colliding():
		cast_point = to_local(get_collision_point())
		collision_particles.process_material.direction = Vector3(dir.x*-1, dir.y*-1, 0)
	
	fill.set_point_position(0, Vector2.ZERO)
	fill.set_point_position(1, cast_point)

	collision_particles.emitting = is_colliding()
	collision_particles.position = cast_point
	
	hit_box.global_position = Vector2(700, 250)
#	to_global(cast_point)
#	beam_particles.position = cast_point * 0.5
#	beam_particles.process_material.emission_box_extents = Vector3(dir.x *cast_point.length() * 0.5, dir.y*cast_point.length() * 0.5, 0)
#	beam_particles.process_material.direction = Vector3(dir.x, dir.y, 0)
#	if global_position.distance_to(cast_point) < 1000:
#		beam_particles.lifetime = 0.1
#	else:
#		beam_particles.lifetime = 0.3


func appear() -> void:
	tween_width(0, line_width, growth_time * 10)


func disappear() -> void:
	tween_width(fill.width, 0, growth_time)


func tween_width(from: float, to: float, duration: float) -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(fill, "width", to, duration).from(from)
