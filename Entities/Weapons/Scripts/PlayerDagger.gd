extends "res://resources/Scripts/HitBox.gd"

@onready var delete_timer = $DeleteTimer
@onready var dagger_sound = $Daggersound
@onready var audio_timer = $AudioTimer
@onready var sprite = $Sprite2D

@export var speed = 1000

var playback_time := 0.0
var size = Vector2(30,15)
var player_or_enemie_hurtbox = "PlayerHurtBox"

func _ready():
	damage = 10
	dagger_sound.play()


func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta


func destroy():
	if dagger_sound.playing == true:
		playback_time = dagger_sound.get_playback_position()
		audio_timer.start(0.2-playback_time)
		self.set_deferred("monitorable", false)
		self.set_deferred("monitoring", false)
		self.visible = false
		set_physics_process(false)
		await audio_timer.timeout
	dagger_sound.stop()
	queue_free()


func _on_VisibilityNotifier2D_screen_exited():
	destroy()


func _on_PlayerDagger_body_entered(body):
	if body.name != player_or_enemie:
		destroy()


func _on_DeleteTimer_timeout():
	destroy()


func _on_VisibilityNotifier2D_screen_entered():
	delete_timer.stop()


func _on_Dagger_area_entered(area):
	if area.name != player_or_enemie_hurtbox:
		destroy()
