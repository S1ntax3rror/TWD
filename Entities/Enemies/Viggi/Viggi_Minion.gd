extends EnemyBase

onready var timer = $Timer
onready var tween = $Tween
onready var hitbox = $HitBox


func _ready():
	hp = 10
	hp_max = 10
	speed = _rng.randi_range(500, 700)
	enemie_type = "minion"
	hitbox.player_or_enemie = self.name


func _physics_process(_delta):
		
	if player and level_navigaition:
		generate_path()
		navigate()
	
	velocity = move_and_slide(velocity, Vector2.ZERO, false, 4)
	
	if hp <= 0:
		death()


