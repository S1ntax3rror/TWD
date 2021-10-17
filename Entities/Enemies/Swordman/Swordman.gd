extends EnemyBase

onready var slash = preload("res://Entities/Weapons/SwordmanSlash.tscn")
onready var attack_cooldown = $AttackCooldown
onready var idle_sprite = $Sprite
onready var run_sprite = $Sprite2

var player_in_attack_range = false
var path_outdated = true

func _ready():
	hp = 80
	hp_max = hp
	visibility_range = 300
	attack_range = 100
	enemie_type = "swordman"
	speed = 300
	set_physics_process(false)
	state = "run"


func _physics_process(_delta):
	if player:
		line_of_sight.look_at(player.global_position)
		player_spotted = check_player_in_range()
		player_dead = player.dead
		if player_spotted:
			last_seen_pos = player.global_position
			player_in_attack_range = check_player_in_attack_range()
			
	if state == "idle":
		if player_spotted == true:
			animation_player.play("Idle")
			state = "run"

	elif state == "run":
		sword_run()

	elif state == "attack":
		animation_player.play("Idle")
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
	velocity = move_and_slide(velocity)


func sword_run():
	if velocity.x < 0:
		idle_sprite.flip_h = true
		run_sprite.flip_h = true
	elif is_equal_approx(velocity.x, 0):
		pass
	else:
		idle_sprite.flip_h = false
		run_sprite.flip_h = false
	animation_player.play("Run")

	if player and level_navigaition:
		if path_outdated == true:
			if player_spotted == true and player_dead == false:
				generate_path_swordy(true)
			elif player_dead == false:
				generate_path_swordy(false)
				
			$Pathupdater.start()
			path_outdated = false
		navigate()
	move()
	
	#check if state transition is needed
	if player_in_attack_range:
		state = "attack"


func generate_path_swordy(vision):
	if level_navigaition != null and player != null and vision == true:
		path = level_navigaition.get_simple_path(global_position, player.global_position, false)
	elif vision == false and last_seen_pos:
		path = level_navigaition.get_simple_path(global_position, last_seen_pos, false)
	else:
		state = "idle"


func fire():
	#create bullet
	var bullet = slash.instance()
	bullet.destination = player.global_position
	#make bullet know its owner and owner know its bullet
	bullet.player_or_enemie = self.name
	bullet_name = bullet.player_or_enemie
	#add bullet to tree
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = Vector2(global_position.x, global_position.y)
	var dagger_rotation = bullet.global_position.direction_to(player.global_position).angle()
	bullet.rotation = dagger_rotation


func _on_Pathupdater_timeout():
	path_outdated = true
