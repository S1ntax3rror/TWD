extends StaticBody2D

onready var animator = $AnimationPlayer
onready var F = $F
onready var sound = $AudioStreamPlayer2D
var player = null
var display_icon = false

func _ready():
	set_physics_process(false)
	var tree = get_tree()
	if tree.has_group("Player"):
		player = tree.get_nodes_in_group("Player")[0]


func _process(_delta):
	if player:
		var distance = global_position.distance_to(player.global_position)

		if distance < 100:
			F.visible = true
			AL.portal_avaiable = true
		else:
			F.visible = false
			AL.portal_avaiable = false

	if Input.is_action_pressed("teleport") and AL.portal_avaiable == true:
		portal_used()


func portal_used():
	AL.temp_player_health = player.hp
	animator.play("close")
	yield(animator, "animation_finished")
	AL.emit_signal("bossfight")
	AL.bossplane = true
	queue_free()


func _on_VisibilityNotifier2D_screen_entered():
	animator.play("open")
	yield(animator, "animation_finished")
	set_physics_process(true)
	animator.play("idle")
	sound.stream_paused = false
	


func _on_VisibilityNotifier2D_screen_exited():
	animator.play("close")
	yield(animator, "animation_finished")
	set_physics_process(false)


func _on_AudioStreamPlayer2D_finished():
	sound.play()

