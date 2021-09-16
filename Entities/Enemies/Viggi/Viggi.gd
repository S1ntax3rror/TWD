extends EnemyBase

onready var StunTimer = $StunDelay
onready var Laser_Weapon = $Laser

var actions = ["laser_attack", "stomp", "stun", "spawn", "protect"]
var death_played = false
var timeout = false

func _ready():
	animation_player.play("Idle")
	action()
	hp = 1000
	hp_max = 1000


func _physics_process(delta):
	if state == "died" and death_played == false:
			boss_death()


func action():
	#play action
	if state != "died":
		var current_action = actions[_rng.randi_range(0,0)]
		call(current_action)

func stunned():
	action()


func laser_attack():
	#select correct Animation
	if Laser_Weapon.col_shape.global_position < global_position:
		animation_player.play("Idle_Left")
	else:
		animation_player.play("Idle_Right")
	
	#Set Laser Variables
	Laser_Weapon.show()
	Laser_Weapon.set_is_casting(true)
	var laser_dir = Vector2(_rng.randf_range(-1, 1), _rng.randf_range(-1, 1))
	Laser_Weapon.cast_beam(laser_dir)
	
	#Wait for attack to finish
	StunTimer.start(2)
	animation_player.play("Idle_Left")
	yield(StunTimer, "timeout")
	
	#reset
	Laser_Weapon.hide()
	Laser_Weapon.set_is_casting(false)
	action()


func stomp():
	action()


func stun():
	StunTimer.start(0.3)
	#Spawn Stun Icon over Hp bar
	animation_player.play("SwordThrow")
	yield(animation_player, "animation_finished")
	animation_player.play("Idle")
	action()


func spawn():
	action()


func protect():
	animation_player.play("Protect")
	yield(animation_player, "animation_finished")
	animation_player.play_backwards("Protect")
	#print("protect")
	action()


func boss_death():
	death_played = true
	health_bar.hide()
	animation_player.play("death")
	yield(animation_player, "animation_finished")
	animation_player.stop()

func _on_StunDelay_timut():
	timeout = true
