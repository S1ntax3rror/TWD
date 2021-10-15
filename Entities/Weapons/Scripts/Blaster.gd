extends "res://resources/Scripts/HitBox.gd"

onready var delete_timer = $DeleteTimer
onready var blaster_sound = $BlaserSound
onready var audio_timer = $AudioTimer
export var speed = 4000

var playback_time := 0.0
var size = Vector2(50,10)


func _ready():
	damage = 15
	

func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta


func destroy():
	if blaster_sound.playing == true:
		playback_time = blaster_sound.get_playback_position()
		audio_timer.start(0.5-playback_time)
		self.set_deferred("monitorable", false)
		self.set_deferred("monitoring", false)
		self.visible = false
		set_physics_process(false)
		yield(audio_timer, "timeout")
	blaster_sound.stop()
	queue_free()


func _on_VisibilityNotifier2D_screen_exited():
	destroy()


func _on_PlayerDagger_body_entered(body):
	if body.name != player_or_enemie:
		destroy()


func _on_DeleteTimer_timeout():
	destroy()


func _on_Blaster_area_entered(area):
	print(area.name)
	if area.name != "PlayerHurtBox":
		destroy()
