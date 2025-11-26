extends Control

func _ready():
	$VBoxContainer/DefeatLabel.text = "Brand Reputation Destroyed!"
	$VBoxContainer/ScoreLabel.text = "Final Score: %d" % Global.score
	$VBoxContainer/CredibilityLabel.text = "Final Credibility: %d" % Global.credibility
	
	$VBoxContainer/RestartButton.pressed.connect(_on_restart_pressed)
	$VBoxContainer/MainMenuButton.pressed.connect(_on_main_menu_pressed)
	$VBoxContainer/CloseButton.pressed.connect(_on_close_pressed)

func _on_restart_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_main_menu_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")

func _on_close_pressed():
	get_tree().quit()