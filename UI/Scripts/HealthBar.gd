extends TextureProgressBar

var tween: Tween = null


func _ready():
	await get_tree().process_frame
	max_value = get_parent().hp_max
	value = get_parent().hp
	hide()

func animate_hp_change(new_hp: int, old_hp: float = value):
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(self, "value", new_hp, 0.1).from(old_hp)
