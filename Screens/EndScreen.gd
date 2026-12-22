extends Control

var win = AL.win
var score = AL.score
var obj_destr = AL.objects_destroied
var boss_slain = AL.boss_slain
var time_take = AL.time
var enemies_slain = AL.enemiesslain

@onready var Score = $ScoreBoard/Score
@onready var Obj_destr = $ScoreBoard/Objects_Destroied
@onready var Boss_slain = $"ScoreBoard/Boss Slain"
@onready var Time_take = $"ScoreBoard/Time Taken"
@onready var Enemies_slain = $"ScoreBoard/Enemies Slain"

func _ready():
	Score.change_value(score)
	Obj_destr.change_value(obj_destr)
	Boss_slain.change_value(boss_slain)
	Time_take.change_value(time_take)
	Enemies_slain.change_value(enemies_slain)
	
	if win:
		$Victory.show()
		$Defeat.hide()
	else:
		$Defeat.show()
		$Victory.hide()

func _on_Continue_pressed():
# warning-ignore:return_value_discarded
	get_tree().change_scene_to_file("res://Screens/Title_Screen.tscn")


func _on_AudioStreamPlayer_finished():
	$AudioStreamPlayer.play()
