extends Control

onready var hp_bar = $PlayerHealthBar
onready var gold_cnt = $GoldCounter

func _ready():
	pass 

func initialize(hp_max, start_gold):
	hp_bar.bar.value = hp_max
	hp_bar.bar.max_value = hp_max
	gold_cnt.label.text = start_gold as String


func change_hp(value):
	hp_bar.change_hp(value)


func gold_update(value):
	gold_cnt.change_gold(value)

