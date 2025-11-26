extends CharacterBody2D

@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D
@onready var animation_player = $AnimationPlayer

const BASE_SPEED: float = 250.0
const BOOSTED_SPEED: float = 400.0

func _physics_process(delta):
	var current_speed = BASE_SPEED
	if Global.has_speed_boost:
		current_speed = BOOSTED_SPEED
	
	# Handle movement
	var direction = Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direction.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direction.y += 1
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction.x += 1
	
	# Normalize diagonal movement
	if direction.length() > 0:
		direction = direction.normalized()
	
	# Apply movement
	velocity = direction * current_speed
	move_and_slide()
	
	# Update sprite rotation based on movement
	if direction.length() > 0:
		sprite.rotation = direction.angle() + PI/2
	else:
		# Keep last rotation when not moving
		pass
	
	# Handle content power activation
	if Input.is_action_just_pressed("ui_accept") and Global.has_speed_boost:
		# Speed boost is already active, could add other powers here
		pass

func _on_area_entered(area):
	if area.is_in_group("sponsor"):
		Global.add_score(50)
		Global.add_credibility(10)
		area.queue_free()
		
	elif area.is_in_group("fake_follower"):
		Global.add_credibility(-15)
		area.queue_free()
		
		# Screen shake effect
		$Camera2D.apply_shake()
		
	elif area.is_in_group("content_power"):
		Global.activate_speed_boost()
		area.queue_free()