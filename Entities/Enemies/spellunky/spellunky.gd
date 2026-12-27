extends EnemyBase

@onready var fireball = preload("res://Entities/Weapons/Fireball.tscn")
@onready var Summon_Breaker = $SummonBreakTImer
var level = "None"
var summoning = true
var searching = false

const SUMMON_RANGE = 300
const MIN_PLAYER_DISTANCE = 50
const BODY_SIZE = Vector2(60, 76)
const WALL_MARGIN = 2.0
const SPOTS_PER_SEARCH = 2
const WORLD_LAYER = 1


func _ready():
	super()
	randomize()
	attack_range = 200
	visibility_range = 500
	knockback_modifier = 0
	await get_tree().process_frame
	if get_tree().has_group("Player"):
		player = get_tree().get_nodes_in_group("Player")[0]

func _physics_process(delta):
	if hp <= 0:
		death()

func choose_summon_place():
	#the screen notifier can call this again while a search is still running
	if searching:
		return
	searching = true
	while summoning and hp > 0:
		Summon_Breaker.start()
		await Summon_Breaker.timeout
		if not is_instance_valid(player):
			break
		#only move once the spot is known to be good, so it never shows up inside a wall
		var spot = find_summon_spot()
		if hp > 0 and spot != null:
			global_position = spot
			visible = true
			summoning = false
			$AnimationPlayer.play("Summon")
			Summon_Breaker.start()
			await Summon_Breaker.timeout
			Summon_Breaker.start()
			await Summon_Breaker.timeout
			Summon_Breaker.start()
			await Summon_Breaker.timeout
			attack()
	searching = false


func find_summon_spot():
	for _try in SPOTS_PER_SEARCH:
		var spot = player.global_position + Vector2(randf_range(-SUMMON_RANGE, SUMMON_RANGE), randf_range(-SUMMON_RANGE, SUMMON_RANGE))
		if is_valid_summon_spot(spot):
			return spot
	return null


func is_valid_summon_spot(spot: Vector2) -> bool:
	if spot.distance_to(player.global_position) <= MIN_PLAYER_DISTANCE:
		return false

	#the whole body has to fit, without touching a wall or an object
	var space := get_world_2d().direct_space_state
	var body := RectangleShape2D.new()
	body.size = BODY_SIZE
	var body_query := PhysicsShapeQueryParameters2D.new()
	body_query.shape = body
	body_query.transform = Transform2D(0, spot)
	body_query.margin = WALL_MARGIN
	body_query.collision_mask = WORLD_LAYER
	if not space.intersect_shape(body_query, 1).is_empty():
		return false

	#nothing may stand between the spot and the player
	var sight_query := PhysicsRayQueryParameters2D.create(spot, player.global_position, WORLD_LAYER)
	if not space.intersect_ray(sight_query).is_empty():
		return false

	#there has to be floor below, which rules out everything outside of the map
	var floor_point := NavigationServer2D.map_get_closest_point(get_world_2d().navigation_map, spot)
	return floor_point.distance_to(spot) < 1.0


func attack():
	animation_player.play("Attack")

func fire():
	var bullet = fireball.instantiate()
	bullet.player_or_enemie = self.name
	bullet.player_or_enemie_hurtbox = "EnemyHurtBox"
	bullet_name = bullet.player_or_enemie
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.rotation = global_position.direction_to(player.global_position).angle()
	$Timer.start()
	await $Timer.timeout



func disappear():
	animation_player.play("WormDown")
	
	#wait .6 sec
	Summon_Breaker.start()
	await Summon_Breaker.timeout
	Summon_Breaker.start()
	await Summon_Breaker.timeout
	Summon_Breaker.start()
	await Summon_Breaker.timeout
	
	visible = false
	summoning = true
	choose_summon_place()


func _on_VisibilityNotifier2D2_screen_entered():
	$SummonBreakTImer.start()
	await $SummonBreakTImer.timeout
	choose_summon_place()


func _on_VisibilityNotifier2D2_screen_exited():
	state = "idle"
