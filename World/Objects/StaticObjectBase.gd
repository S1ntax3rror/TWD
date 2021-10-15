extends StaticBody2D

var worth = 1
var _rng = RandomNumberGenerator

func _ready():
#	add_child()
	set_physics_process(false)


func die():
	pass
##	var player = get_tree().get_nodes_in_group("Player")[0]
#	if get_tree().get_nodes_in_group("Player"):
#		var gold = _rng.randi_range(worth/3*2,worth)
#		player.interface.gold_update(gold)


func _on_VisibilityNotifier2D_screen_entered():
	set_physics_process(true)


func _on_VisibilityNotifier2D_screen_exited():
	set_physics_process(false)


func _on_ObjectHurtBox_area_entered(area):
	die()
