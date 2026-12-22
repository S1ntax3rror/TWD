extends EnemyBase


@onready var dagger = preload("res://Entities/Weapons/featherdagger.tscn")
@onready var attack_cooldown = $AttackCooldown


var player_in_attack_range = false
var path_outdated = true
var offset_angle = 20


func _ready():
	hp = 40
	hp_max = 40
	visibility_range = 200
	attack_range = 500
	enemie_type = "archer"
	set_physics_process(false)


func _physics_process(_delta):
	if player:
		line_of_sight.look_at(player.global_position)
		player_spotted = check_player_in_range()
		player_dead = player.dead
		if player_spotted:
			player_in_attack_range = check_player_in_attack_range()

	if state == "idle":
		if player:
			if player_spotted == true and player_dead == false:
				state = "run"

	elif state == "run":
		#navigate enemy
		if player and level_navigaition:
			if path_outdated == true:
				generate_path()
				$Pathupdater.start()
				path_outdated = false
			navigate()
		move()
		
		#check if state transition is needed
		if player_spotted == false:
			state = "idle"
		if player_in_attack_range:
			state = "attack"

	elif state == "attack":
		if attack_cooldown.is_stopped():
			attack_cooldown.start()
			fire()
		
		#check if state transition is needed
		if player_spotted and player_in_attack_range == false:
			state = "run"
		elif player_spotted == false or player_dead == true:
			state = "idle"
		

	if hp <= 0:
		death()

func move():
	set_velocity(velocity)
	move_and_slide()
	velocity = velocity


func fire():
	#create bullet
	var bullets = []
	for x in range(0,3):
		bullets.append(dagger.instantiate())
		#make bullet know its owner and owner know its bullet
		bullets[x].player_or_enemie = self.name
		bullets[x].player_or_enemie_hurtbox = "EnemyHurtBox"
		bullet_name = bullets[x].player_or_enemie
		#add bullet to tree
		get_tree().current_scene.add_child(bullets[x])
	
	var length_of_bullet_array = len(bullets)/2
	
	for x in range(0, length_of_bullet_array):
		var angle_to_player = global_position.direction_to(player.global_position).angle()
		angle_to_player += deg_to_rad(offset_angle*(x+1))
		var direction_to_player = Vector2(cos(angle_to_player), sin(angle_to_player))
		bullets[x].global_position = global_position + 50 * direction_to_player
		bullets[x].rotation = global_position.direction_to(bullets[x].global_position).angle()
	
	for x in range(0, length_of_bullet_array):
		var angle_to_player = global_position.direction_to(player.global_position).angle()
		angle_to_player -= deg_to_rad(offset_angle*(x+1))
		var direction_to_player = Vector2(cos(angle_to_player), sin(angle_to_player))
		bullets[x+length_of_bullet_array+1].global_position = global_position + 50 * direction_to_player
		bullets[x+length_of_bullet_array+1].rotation = global_position.direction_to(bullets[x+length_of_bullet_array+1].global_position).angle()
	
	var angle_to_player = global_position.direction_to(player.global_position).angle()
	var direction_to_player = Vector2(cos(angle_to_player), sin(angle_to_player))
	bullets[length_of_bullet_array].global_position = global_position + 50 * direction_to_player
	bullets[length_of_bullet_array].rotation = global_position.direction_to(bullets[length_of_bullet_array].global_position).angle()

func _on_Pathupdater_timeout():
	path_outdated = true
