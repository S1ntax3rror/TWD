extends EnemyBase

onready var timer = $Timer
onready var tween = $Tween

var last_seen_pos: Vector2
export var jump_range = 20

func _ready():
	hp = 100000
	hp_max = 100000
	state = "run"


func _physics_process(delta):
	state = "run"
	if player:
		line_of_sight.look_at(player.global_position)
		player_spotted = check_player_in_range()
		player_dead = player.dead
	
	if state == "idle":
		animation_player.play("Idle")
		
		if player:
			if player_spotted == true and player_dead == false:
				state = "run"
	
	
	elif state == "run":
		var direction: Vector2
		
		if player and level_navigaition:
			path = level_navigaition.get_simple_path(global_position, player.global_position, true)
			
#		if path.size() > 0:
#			direction = global_position.direction_to(path[1])
		if path.size() > 0:
			while position.distance_to(path[0]) < jump_range:
				path.pop_front()
				print("nonoonooo")
		print(path)
		if path.size() > 0:
			print(global_position.distance_to(path[0]))
		if path.size() > 0:
			tween.start()
			tween.interpolate_property(self, "position", position, path[0], 2,Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
			yield(tween, "tween_completed")
		if player_spotted == false or player_dead == true and player != null:
			state = "idle"
		
		
	elif state == "pause":
		animation_player.play("Idle")
		yield(animation_player, "animation_finished")
		
	if hp <= 0:
		death()


