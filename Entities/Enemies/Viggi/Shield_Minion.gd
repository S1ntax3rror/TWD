extends EnemyBase

@onready var animator = $AnimationPlayer

func _ready():
	super()
	AL.shield_minions_alive += 1
	hp_max = 1
	hp = hp_max
	shield = 0
	enemie_type = "minion"
#	animator.play("start")
	


func _physics_process(_delta):
	if hp <= 0:
		AL.shield_minions_alive -= 1
		death()


func _on_AnimationPlayer_animation_finished(_anim_name):
	animator.stop()

