extends Node

signal credibility_changed(new_credibility: int)
signal score_changed(new_score: int)

var score: int = 0
var credibility: int = 100
var max_credibility: int = 100
var has_speed_boost: bool = false
var speed_boost_timer: float = 0.0
var speed_boost_duration: float = 5.0

func add_score(points: int):
	score += points
	score_changed.emit(score)

func add_credibility(amount: int):
	credibility = clamp(credibility + amount, 0, max_credibility)
	credibility_changed.emit(credibility)

func activate_speed_boost():
	has_speed_boost = true
	speed_boost_timer = speed_boost_duration

func _process(delta):
	if has_speed_boost:
		speed_boost_timer -= delta
		if speed_boost_timer <= 0:
			has_speed_boost = false

func reset_game():
	score = 0
	credibility = 100
	has_speed_boost = false
	speed_boost_timer = 0.0