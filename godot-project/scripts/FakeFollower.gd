extends Area2D

@onready var sprite = $Sprite2D
@onready var animation_player = $AnimationPlayer

var move_speed: float = 80.0
var move_direction: Vector2 = Vector2.ZERO
var change_direction_timer: float = 0.0

func _ready():
	add_to_group("fake_follower")
	body_entered.connect(_on_body_entered)
	_change_direction()

func _process(delta):
	# Change direction periodically
	change_direction_timer -= delta
	if change_direction_timer <= 0:
		_change_direction()
	
	# Move in current direction
	position += move_direction * move_speed * delta
	
	# Bounce off screen edges
	if position.x < 50 or position.x > 950:
		move_direction.x *= -1
		_change_direction_timer()
	if position.y < 50 or position.y > 650:
		move_direction.y *= -1
		_change_direction_timer()
	
	# Update sprite rotation
	sprite.rotation = move_direction.angle()

func _change_direction():
	move_direction = Vector2(
		randf_range(-1, 1),
		randf_range(-1, 1)
	).normalized()
	_change_direction_timer()

func _change_direction_timer():
	change_direction_timer = randf_range(2.0, 4.0)

func _on_body_entered(body):
	if body.is_in_group("player"):
		# Damage effect
		$DamageEffect.emitting = true
		sprite.visible = false
		
		# Wait for effect to finish before freeing
		await get_tree().create_timer(0.5).timeout
		queue_free()