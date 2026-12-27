extends TextureProgressBar

var tween: Tween = null


func animate_hp_change(new_hp: int, old_hp: int = value):
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(self, "value", new_hp, 0.3).from(old_hp)
