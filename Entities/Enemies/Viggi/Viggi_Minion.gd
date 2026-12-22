extends EnemyBase

@onready var timer = $Timer
@onready var tween = $Tween
@onready var hitbox = $HitBox


func _ready():
	hp = 10
	hp_max = 10
	speed = _rng.randi_range(250, 400)
	enemie_type = "minion"
	hitbox.player_or_enemie = self.name


func _physics_process(_delta):
	if player and level_navigaition:
		generate_path()
		navigate()
	
	set_velocity(velocity)
	set_up_direction(Vector2.ZERO)
	set_floor_stop_on_slope_enabled(false)
	set_max_slides(4)
	move_and_slide()
	velocity = velocity
	
	if hp <= 0:
		death()


