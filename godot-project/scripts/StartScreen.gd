extends Control

func _ready():
	$VBoxContainer/StartButton.pressed.connect(_on_start_pressed)
	$VBoxContainer/CloseButton.pressed.connect(_on_close_pressed)
	
	# Set up the game title and instructions
	$VBoxContainer/TitleLabel.text = "Influencer Quest: Brand Builder"
	$VBoxContainer/InstructionsLabel.text = """
	Welcome to the world of digital influence!
	
	Controls:
	• W/A/S/D or Arrow Keys - Move your influencer
	• Spacebar - Use Content Power (when available)
	• ESC - Pause game
	
	Objectives:
	• Collect sponsors to gain credibility and score
	• Avoid fake followers (they damage your reputation!)
	• Grab Content Powers for temporary speed boosts
	• Reach 500 credibility to become a Mega Influencer!
	
	Your current credibility: 100/500
	Good luck on your journey to fame!
	"""

func _on_start_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_close_pressed():
	get_tree().quit()