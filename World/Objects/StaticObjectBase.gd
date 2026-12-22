extends StaticBody2D


@onready var deffect = $DeathEffect
@onready var colshape = $CollisionShape2D
@onready var hurtbox = $ObjectHurtBox
@onready var death_effect = preload("res://Entities/Effects/Deatheffect.tscn")


var worth = 1
var _rng = RandomNumberGenerator.new()
var player = null


func _ready():
#	add_child()
	set_physics_process(false)


func die():
	AL.objects_destroied += 1
	deffect.play()
	if get_tree().has_group("Player"):
		player = get_tree().get_nodes_in_group("Player")[0]
		var score = _rng.randi_range(0, worth)
		player.interface.score_update(score)
	spawn_effect(death_effect)
	hide()
	AL.spawn_item(self.global_position)
	colshape.set_deferred("disabled", true)
	hurtbox.set_deferred("monitorable", false)
	hurtbox.set_deferred("monitoring", false)
	if deffect.playing:
		await deffect.finished
	queue_free()


func spawn_effect(EFFECT: PackedScene, effect_position: Vector2 = global_position):
	if EFFECT:
		var effect = EFFECT.instantiate()
		get_tree().current_scene.add_child(effect)
		effect.global_position = effect_position
		effect.global_position = effect_position
		return effect


func _on_VisibilityNotifier2D_screen_entered():
	set_physics_process(true)


func _on_VisibilityNotifier2D_screen_exited():
	set_physics_process(false)


# warning-ignore:unused_argument
func _on_ObjectHurtBox_area_entered(area):
	die()
