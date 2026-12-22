extends TextureProgressBar


func animate_hp_change(new_hp: int, old_hp: int = value):
	$Tween.interpolate_property(self, "value", old_hp, new_hp, 0.3, Tween.EASE_IN_OUT, 0.025)
	$Tween.start()
