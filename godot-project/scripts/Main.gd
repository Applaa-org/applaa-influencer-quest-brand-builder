extends Node2D

@onready var player = $Player
@onready var credibility_label = $UI/CredibilityLabel
@onready var score_label = $UI/ScoreLabel
@onready var power_indicator = $UI/PowerIndicator
@onready var victory_timer = $VictoryTimer

var sponsors_collected: int = 0
var goal_credibility: int = 500

func _ready():
	# Connect global signals
	Global.credibility_changed.connect(_on_credibility_changed)
	Global.score_changed.connect(_on_score_changed)
	
	# Set up UI
	_update_ui()
	
	# Spawn initial entities
	_spawn_entities()

func _process(delta):
	_update_ui()
	
	# Check victory condition
	if Global.credibility >= goal_credibility:
		if victory_timer.is_stopped():
			victory_timer.start()
	
	# Check defeat condition
	if Global.credibility <= 0:
		get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")

func _update_ui():
	credibility_label.text = "Credibility: %d/%d" % [Global.credibility, goal_credibility]
	score_label.text = "Score: %d" % Global.score
	
	if Global.has_speed_boost:
		power_indicator.text = "Content Power: SPEED BOOST (%.1fs)" % Global.speed_boost_timer
		power_indicator.modulate = Color.YELLOW
	else:
		power_indicator.text = "Content Power: None"
		power_indicator.modulate = Color.GRAY

func _on_credibility_changed(new_credibility: int):
	credibility_label.text = "Credibility: %d/%d" % [new_credibility, goal_credibility]

func _on_score_changed(new_score: int):
	score_label.text = "Score: %d" % new_score

func _spawn_entities():
	# Spawn sponsors
	for i in range(8):
		var sponsor = preload("res://scenes/Sponsor.tscn").instantiate()
		sponsor.position = Vector2(
			randf_range(100, 900),
			randf_range(100, 600)
		)
		add_child(sponsor)
	
	# Spawn fake followers
	for i in range(6):
		var fake_follower = preload("res://scenes/FakeFollower.tscn").instantiate()
		fake_follower.position = Vector2(
			randf_range(100, 900),
			randf_range(100, 600)
		)
		add_child(fake_follower)
	
	# Spawn content powers
	for i in range(3):
		var content_power = preload("res://scenes/ContentPower.tscn").instantiate()
		content_power.position = Vector2(
			randf_range(100, 900),
			randf_range(100, 600)
		)
		add_child(content_power)

func _on_victory_timer_timeout():
	get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")