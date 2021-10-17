extends EnemyBase

onready var slash = preload("res://Entities/Weapons/SwordmanSlash.tscn")
onready var attack_cooldown = $AttackCooldown
onready var idle_sprite = $Sprite
onready var run_sprite = $Sprite2
onready var shadow_time = $ShadowTimer

var player_in_attack_range = false
var path_outdated = true
var shadow_timer_triggered = false

func _ready():
	hp = 80
	hp_max = hp
	visibility_range = 1000
	attack_range = 75
	enemie_type = "swordman"
	speed = 450
	set_physics_process(false)
	state = "idle"


func _physics_process(_delta):
	if player:
		line_of_sight.look_at(player.global_position)
		player_spotted = check_player_in_range()
		player_dead = player.dead
		if player_spotted:
			player_in_attack_range = check_player_in_attack_range()
			
	if state == "idle":
		animation_player.play("Idle")
		if player_spotted == true and player_dead == false:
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
	
	animation_player.play("Run")
	
	if velocity.x < 0:
		idle_sprite.flip_h = true
		run_sprite.flip_h = true
	elif velocity.x > 0:
		idle_sprite.flip_h = false
		run_sprite.flip_h = false

	if player and level_navigaition:
		if path_outdated == true:
			generate_path_swordy(player_spotted)
			$Pathupdater.start()
			path_outdated = false
			last_seen_pos = player.global_position

	navigate_swordy()
	move()
	
	#check if state transition is needed
	if player_in_attack_range:
		state = "attack"
	elif player_dead == true:
		state = "idle"
	elif path.size() < 2:
		state = "idle"


func navigate_swordy(): #define next position to go to
	if path.size() > 1:
		velocity = global_position.direction_to(path[1]) * speed
		
		if global_position.distance_to(path[0]) < 25:
			path.pop_front()


func generate_path_swordy(vision):
	print("generating", global_position)
	if vision == true:
		if shadow_timer_triggered == true:
			shadow_timer_triggered = false

		path = level_navigaition.get_simple_path(global_position, player.global_position, false)

	elif vision == false and last_seen_pos.distance_to(global_position) > 30:
		path = level_navigaition.get_simple_path(global_position, last_seen_pos, false)
		if shadow_timer_triggered == false:
			shadow_time.start()
			shadow_timer_triggered = true

	else:
		state = "idle"


func fire():
	#create bullet
	var bullet = slash.instance()
	bullet.start_pos = global_position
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


func _on_ShadowTimer_timeout():
	state = "idle"
