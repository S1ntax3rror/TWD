extends Control

onready var hp_bar = $PlayerHealthBar
onready var score_cnt = $ScoreCounter


func initialize(hp, hp_max, start_score):
	hp_bar.initialize(hp, hp_max)
	hp_bar.bar.value = hp_max
	hp_bar.bar.max_value = hp_max
	score_cnt.change_score(start_score)


func change_hp(value):
	hp_bar.change_hp(value)


func score_update(value):
	score_cnt.change_score(value)

