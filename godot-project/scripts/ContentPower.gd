extends Area2D

@onready var sprite = $Sprite2D
@onready var animation_player = $AnimationPlayer

func _ready():
	add_to_group("content_power")
	body_entered.connect(_on_body_entered)
	
	# Animate the power-up
	animation_player.play("pulse")

func _on_body_entered(body):
	if body.is_in_group("player"):
		# Collection effect
		$CollectionEffect.emitting = true
		sprite.visible = false
		
		# Wait for effect to finish before freeing
		await get_tree().create_timer(0.5).timeout
		queue_free()