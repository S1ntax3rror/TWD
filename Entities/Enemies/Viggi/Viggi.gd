
extends EnemyBase

onready var StunTimer = $StunDelay
onready var BossStunTimer = $Boss_Stun_Timer
onready var Laser_Weapon = $Laser
onready var Minion_Spawn = $MinionSpawnPoint
onready var Minion = preload("res://Entities/Enemies/Viggi/Minion.tscn")
onready var Shield_minion = preload("res://Entities/Enemies/Viggi/Shield_Minion.tscn")

var actions = ["laser_attack", "spawn", "protect"]
var death_played = false
var timeout = false
var Boss_stun_time = 2
var Protect_shield = 0.9
var Normal_shield = 0.2
var regen_rate = 5
var currently_active = false
var t = Timer.new()
var action_range = 1

func _ready():
	AL.bossfight_for_minimap = true
	animation_player.play("Idle_Left")
	action()
	hp = 1500
	hp_max = 1500
	enemie_type = "viggi"
	knockback_modifier = 0
	worth = 150
	size = 100
	
	t.set_wait_time(0.02)
	t.set_one_shot(true)
	self.add_child(t)

func _physics_process(_delta):
	if state == "died" and death_played == false:
		set_physics_process(false)
		boss_death()
	if currently_active == false:
		action()


func action():
	#select correct Animation
	currently_active = true
	select_animation()
	#Give the Player some time
	yield(get_tree().create_timer(2),"timeout")
	#play action
	if state != "died":
		if hp < hp_max*0.3 and AL.shield_used == false:
			protect()
			AL.shield_used = true
			var dummy = _rng.randi_range(0,4)
			if dummy == 4:
				action_range = 2
		
		else:
			var current_action = actions[_rng.randi_range(0,action_range)]
#			var current_action = actions[_rng.randi_range(0,0)]
			call(current_action)

func select_animation():
	if player:
		if player.global_position < global_position:
			animation_player.play("Idle_Left")
		else:
			animation_player.play("Idle_Right")



func laser_attack():
	#Set Laser Variables
	Laser_Weapon.show()
	Laser_Weapon.set_is_casting(true)
	var laser_dir = Vector2(1,0)
	#choose up or down
	var up_down = _rng.randi_range(0,1)
	var angle = 0
	var standart_dir = Vector2(500, 0)
	if player:
		laser_dir = global_position.direction_to(player.global_position) 


		angle = standart_dir.angle_to(laser_dir)
		print(angle)
		if up_down == 0:
			angle += deg2rad(20)
		else:
			angle -= deg2rad(20)

	laser_dir.x = cos(angle)
	laser_dir.y = sin(angle)
	print(angle)
	print(laser_dir)
	Laser_Weapon.cast_beam(laser_dir)
	Laser_Weapon.laser_sound.play()


	for _x in range(0,90):
		if up_down == 0:
			angle -= deg2rad(.33)
		else:
			angle += deg2rad(.33) 

		laser_dir.x = cos(angle)
		laser_dir.y = sin(angle)

		Laser_Weapon.cast_beam(laser_dir)

		t.start()
		yield(t, "timeout")

		if state == "died":
			break


	#reset
	Laser_Weapon.hide()
	Laser_Weapon.set_is_casting(false)
	currently_active = false


func protect():
#	print("protect")
	animation_player.play("Protect")
	#spawn minions on position 2Ds in group viggishield
	var nodes = get_tree().get_nodes_in_group("Shield_pos")
	for x in nodes:
		var shield_minion = Shield_minion.instance()
		get_tree().current_scene.add_child(shield_minion)
		shield_minion.global_position = x.global_position
	yield(animation_player, "animation_finished")
	shield = Protect_shield
	while AL.shield_minions_alive > 0 and state != "died":
		set_hp(hp + regen_rate * AL.shield_minions_alive)
		yield(get_tree().create_timer(0.25),"timeout")
		
		if state == "died":
			var minis = get_tree().get_nodes_in_group("shield_minion")
			for member in minis:
				member.queue_free()
	#when minions die 
	shield = Normal_shield
	if state != "died":
		animation_player.play_backwards("Protect")
		yield(animation_player, "animation_finished")
		currently_active = false


func spawn():
#	print("spawn")
	for x in range(0,3):
		var minion_missle = Minion.instance()
		get_tree().current_scene.add_child(minion_missle)
		minion_missle.global_position = Vector2(global_position.x+15*x, global_position.y)
		minion_missle.scale = Vector2(2,2)
		$SpawnDelay.start()
		yield($SpawnDelay, "timeout")
	currently_active = false


func boss_death():
	player.scoresteal.score += worth
	AL.win = true
	AL.boss_death = true
	AL.boss_slain = true
	player.update_end()
	death_played = true
	health_bar.hide()
	animation_player.play("death")
	yield(animation_player, "animation_finished")
	animation_player.stop()
	AL.boss_death = true
