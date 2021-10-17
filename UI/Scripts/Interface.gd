extends Control

onready var hp_bar = $PlayerHealthBar
onready var score_cnt = $ScoreCounter
onready var anim = $ChangWeapon

func initialize(hp, hp_max, start_score):
	hp_bar.initialize(hp, hp_max)
	hp_bar.bar.value = hp_max
	hp_bar.bar.max_value = hp_max
	score_cnt.change_score(start_score)


func change_weapon(weapon_name):
	if weapon_name == "Dagger":
		anim.play("Dagger")
	elif weapon_name == "Blaster":
		anim.play("Blaster")


func change_hp(value):
	hp_bar.change_hp(value)


func score_update(value):
	score_cnt.change_score(value)

