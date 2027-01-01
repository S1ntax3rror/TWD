extends EnemyBase

@onready var timer = $Timer
@onready var hitbox = $HitBox


func _ready():
	super()
	hp_max = 10
	hp = hp_max
	speed = _rng.randi_range(250, 400)
	enemie_type = "minion"
	hitbox.player_or_enemie = self.name
	hitbox.absorbable = false


func _physics_process(_delta):
	if player and level_navigaition:
		generate_path()
		navigate()
	
	move_and_slide()
	
	if hp <= 0:
		death()


