extends EnemyBase

export var visibility_range = 1500

func _physics_process(delta):
	if player:
		line_of_sight.look_at(player.global_position)
		player_spotted = check_player_in_range()
	if state == "idle":
		if player_spotted == true:
			state = "run"
	elif state == "run":
		if player and level_navigaition:
			generate_path()
			navigate()
		move()
		if player_spotted == false:
			state = "idle"
	elif state == "attack":
		pass

	if hp <= 0:
		death()

func move():
	velocity = move_and_slide(velocity)
