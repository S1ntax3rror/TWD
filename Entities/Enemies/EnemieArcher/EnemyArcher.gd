extends EnemyBase


onready var dagger = preload("res://Entities/Weapons/PlayerDagger.tscn")
onready var attack_cooldown = $AttackCooldown

var player_in_attack_range = false
var path_outdated = true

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
	velocity = move_and_slide(velocity)


func fire():
	#create bullet
	var bullet = dagger.instance()
	#make bullet know its owner and owner know its bullet
	bullet.player_or_enemie = self.name
	bullet.player_or_enemie_hurtbox = "EnemyHurtBox"
	bullet_name = bullet.player_or_enemie
	#add bullet to tree
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = Vector2(global_position.x, global_position.y - 20)
	var dagger_rotation = bullet.global_position.direction_to(player.global_position).angle()
	bullet.rotation = dagger_rotation


func _on_VisibilityNotifier2D_screen_entered():
	set_physics_process(true)


func _on_VisibilityNotifier2D_screen_exited():
	set_physics_process(false)


func _on_Pathupdater_timeout():
	path_outdated = true
