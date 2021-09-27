extends EnemyBase

onready var StunTimer = $StunDelay
onready var Laser_Weapon = $Laser
onready var Minion_Spawn = $MinionSpawnPoint
onready var minion = preload("res://Entities/Enemies/Viggi/Minion.tscn")

var actions = ["laser_attack", "spawn", "stomp", "protect"]
var death_played = false
var timeout = false
var delay = 2

func _ready():
	animation_player.play("Idle_Left")
	action()
	hp = 1000
	hp_max = 1000
	enemie_type = "viggi"
	knockback_modifier = 0


func _physics_process(_delta):
	if state == "died" and death_played == false:
			boss_death()


func action():
	#select correct Animation
	if Laser_Weapon.col_shape.global_position < global_position:
		animation_player.play("Idle_Left")
	else:
		animation_player.play("Idle_Right")

	#play action
	if state != "died":
		var current_action = actions[_rng.randi_range(0,1)]
		call(current_action)
		StunTimer.start(delay)
		yield(StunTimer, "timeout")


func laser_attack():
	#Set Laser Variables
	print("laser")
	Laser_Weapon.show()
	Laser_Weapon.set_is_casting(true)
	var laser_dir = Vector2(1,0)
	var up_down = _rng.randi_range(0,1)
	var angle = 0
	var looping_variable = 90

	if player:
		laser_dir = global_position.direction_to(player.global_position)
		angle = acos(laser_dir.x)
		if up_down == 0:
			angle += deg2rad(20)
		else:
			angle -= deg2rad(20)

	Laser_Weapon.cast_beam(laser_dir)
	var finished = false
	Laser_Weapon.laser_sound.play()
	
	var t = Timer.new()
	t.set_wait_time(0.02)
	t.set_one_shot(true)
	self.add_child(t)
	
	while not finished:
		if up_down == 0:
			angle -= deg2rad(1)
		else:
			angle += deg2rad(1) 
		
		laser_dir.x = cos(angle)
		laser_dir.y = sin(angle)
		
		Laser_Weapon.cast_beam(laser_dir)
		
		t.start()
		yield(t, "timeout")
		
		looping_variable -= 1
		
		if looping_variable <= 0:
			break
	
	#reset
	Laser_Weapon.hide()
	Laser_Weapon.set_is_casting(false)
	action()


func protect():
	animation_player.play("Protect")
	yield(animation_player, "animation_finished")
	animation_player.play_backwards("Protect")
	action()


func spawn():
	print("spawn")
	var minion_missle = minion.instance()
	call_deferred("add_child", minion_missle)
#	get_tree().current_scene.add_child(minion_missle)
	minion_missle.global_position = Minion_Spawn.global_position
	minion_missle.scale = Vector2(2,2)
	action()


func boss_death():
	death_played = true
	health_bar.hide()
	animation_player.play("death")
	yield(animation_player, "animation_finished")
	animation_player.stop()
