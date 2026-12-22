extends "res://resources/Scripts/HitBox.gd"

@onready var delete_timer = $Deathtimer
@onready var feathersound = $feathersound
@onready var audio_timer = $Audiotimer
@onready var sprite = $Sprite2D

@export var speed = 450

var playback_time := 0.0
var size = Vector2(30,15)
var player_or_enemie_hurtbox = "PlayerHurtBox"

func _ready():
	damage = 25
	feathersound.play()


func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta


func destroy():
	if feathersound.playing == true:
		playback_time = feathersound.get_playback_position()
		audio_timer.start(0.2-playback_time)
		self.set_deferred("monitorable", false)
		self.set_deferred("monitoring", false)
		self.visible = false
		set_physics_process(false)
		await audio_timer.timeout
	feathersound.stop()
	queue_free()




func _on_Area2D_area_entered(area):
	if area.name != player_or_enemie_hurtbox:
		destroy()


func _on_Area2D_body_entered(body):
	if body.name != player_or_enemie:
		destroy()


func _on_VisibilityNotifier2D_screen_entered():
	delete_timer.stop()


func _on_VisibilityNotifier2D_screen_exited():
	destroy()


func _on_Deathtimer_timeout():
	destroy()


func _on_killaudio_timeout():
	feathersound.stop()
