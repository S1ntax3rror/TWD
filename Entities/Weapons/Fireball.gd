extends "res://resources/Scripts/HitBox.gd"

@onready var delete_timer = $DeleteTimer
@onready var death_timer = $Deathtimer
@onready var firesound = $Firesound
@onready var audio_timer = $Audiotimer
@onready var sprite = $Sprite2D
@onready var animation_timer = $AnimationTimer
@onready var explosion = $explosion
@export var speed = 450

var playback_time := 0.0
var size = Vector2(30,15)
var player_or_enemie_hurtbox = "PlayerHurtBox"
var rotaion = Vector2.ZERO

func _ready():
	damage = 40
	firesound.play()


func _physics_process(delta):
	var direction = Vector2.RIGHT.rotated(rotation)
	global_position += speed * direction * delta
	


func destroy():
	explosion.visible = true
	sprite.visible = false
	firesound.stop()
	$Deathsound.play()
	$Audiotimer.start()
	set_deferred("monitorable", false)
	set_deferred("monitoring", false)
	set_physics_process(false)
	for x in range(0, 30):
		explosion.frame = 30 - x
		delete_timer.start()
		await delete_timer.timeout



func _on_AnimationTimer_timeout():
	if sprite.frame > 58:
		sprite.frame = 0
	else: 
		sprite.frame += 1
	animation_timer.start()


func _on_VisibilityNotifier2D_screen_exited():
	destroy()


func _on_Fireball_area_entered(area):
	if area.name != player_or_enemie_hurtbox:
		destroy()


func _on_Fireball_body_entered(body):
	if body.name != player_or_enemie:
		destroy()


func _on_VisibilityNotifier2D_screen_entered():
	delete_timer.stop()


func _on_Deathtimer_timeout():
	destroy()


func _on_Audiotimer_timeout():
	queue_free()
