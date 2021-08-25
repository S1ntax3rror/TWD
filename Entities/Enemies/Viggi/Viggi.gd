extends EnemyBase

onready var StunTimer = $StunDelay
onready var StunAttackTimer = $StunAttackDelay
onready var ActionIndicatiorTimer = $ActionIndicatorDelay


var actions = ["laser_attack", "stomp", "stun", "spawn", "protect"]
var death_played = false

func _ready():
	animation_player.play("Idle")
	set_max_hp(500)
	hp = 500


func _physics_process(delta):
	if StunTimer.is_stopped() and state != "died":
		stunned()
	if state == "died" and death_played == false:
		boss_death()
		


func action():
	var current_action = actions[_rng.randi_range(0,3)]
	call(current_action)

func stunned():
	StunTimer.start(2)
	animation_player.play("Idle_Left")
	yield(animation_player, "animation_finished")
	action()


func laser_attack():
	print("laser")


func stomp():
	print("stomp")


func stun():
	ActionIndicatiorTimer.start(0.3)
	#Spawn Stun Icon over Hp bar
	animation_player.play("SwordThrow")
	yield(animation_player, "animation_finished")
	animation_player.play("Idle")


func spawn():
	print("spawn")

func protect():
	animation_player.play("Protect")
	yield(animation_player, "animation_finished")
	animation_player.play_backwards("Protect")
	print("protect")


func boss_death():
	animation_player.play("death")
	yield(animation_player, "animation_finished")
	animation_player.stop()
	death_played = true


func _on_StunDelay_timeout():
	action()
