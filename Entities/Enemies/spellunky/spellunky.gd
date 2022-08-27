extends EnemyBase

onready var fireball = preload("res://Entities/Weapons/Fireball.tscn")
onready var Summon_Breaker = $SummonBreakTImer
var level = "None"
var summoning = true


func _ready():
	randomize()
	attack_range = 200
	visibility_range = 500
	yield(get_tree(), "idle_frame")
	if get_tree().has_group("Player"):
		player = get_tree().get_nodes_in_group("Player")[0]

func _physics_process(delta):
	if hp <= 0:
		death()

func choose_summon_place():
	while summoning:
		Summon_Breaker.start()
		yield(Summon_Breaker, "timeout")
		var provisional_coords = player.global_position
		provisional_coords += Vector2(rand_range(-300, 300),rand_range(-300, 300))
		global_position = provisional_coords
		var direction_to_player = global_position.direction_to(player.global_position)
		line_of_sight.cast_to = direction_to_player * 3000
		line_of_sight.force_raycast_update()
		if check_player_in_range() and global_position.distance_to(player.global_position) > 50:
			visible = true
			summoning = false
			$AnimationPlayer.play("Summon")
			Summon_Breaker.start()
			yield(Summon_Breaker, "timeout")
			Summon_Breaker.start()
			yield(Summon_Breaker, "timeout")
			Summon_Breaker.start()
			yield(Summon_Breaker, "timeout")
			attack()
		
		
func attack():
	animation_player.play("Attack")

func fire():
	var bullet = fireball.instance()
	bullet.player_or_enemie = self.name
	bullet.player_or_enemie_hurtbox = "EnemyHurtBox"
	bullet_name = bullet.player_or_enemie
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.rotation = global_position.direction_to(player.global_position).angle()
	$Timer.start()
	yield($Timer, "timeout")



func disappear():
	animation_player.play("WormDown")
	
	#wait .6 sec
	Summon_Breaker.start()
	yield(Summon_Breaker, "timeout")
	Summon_Breaker.start()
	yield(Summon_Breaker, "timeout")
	Summon_Breaker.start()
	yield(Summon_Breaker, "timeout")
	
	visible = false
	summoning = true
	choose_summon_place()


func _on_VisibilityNotifier2D2_screen_entered():
	$SummonBreakTImer.start()
	yield($SummonBreakTImer, "timeout")
	choose_summon_place()
	print(true)


func _on_VisibilityNotifier2D2_screen_exited():
	state = "idle"
	print(false)
