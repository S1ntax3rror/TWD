extends TextureProgress

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func animate_hp_change(new_hp: int, old_hp: int = value):
	$Tween.interpolate_property(self, "value", old_hp, new_hp, 0.1, Tween.EASE_IN_OUT, 0.025)
	$Tween.start()
