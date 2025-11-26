extends Camera2D

var shake_amount: float = 0.0
var shake_duration: float = 0.0

func apply_shake():
	shake_amount = 10.0
	shake_duration = 0.3

func _process(delta):
	if shake_duration > 0:
		shake_duration -= delta
		offset = Vector2(
			randf_range(-shake_amount, shake_amount),
			randf_range(-shake_amount, shake_amount)
		) * (shake_duration / 0.3)
	else:
		offset = Vector2.ZERO