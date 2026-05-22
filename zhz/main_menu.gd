extends Control

func _ready():
	$ExitDialog.visible = false
	$MusicPlayer.finished.connect($MusicPlayer.play)
	$MusicPlayer.play()

	$MenuContainer/BtnNewGame.pressed.connect(_on_new_game_pressed)
	$MenuContainer/BtnContinue.pressed.connect(_on_continue_pressed)
	$MenuContainer/BtnSettings.pressed.connect(_on_settings_pressed)
	$MenuContainer/BtnAbout.pressed.connect(_on_about_pressed)
	$MenuContainer/BtnExit.pressed.connect(_on_exit_pressed)
	$ExitDialog/BtnConfirm.pressed.connect(_on_confirm_pressed)
	$ExitDialog/BtnCancel.pressed.connect(_on_cancel_pressed)

func _on_new_game_pressed():
	get_tree().change_scene_to_file("res://new_game.tscn")

func _on_continue_pressed():
	get_tree().change_scene_to_file("res://continue.tscn")

func _on_settings_pressed():
	get_tree().change_scene_to_file("res://settings.tscn")

func _on_about_pressed():
	get_tree().change_scene_to_file("res://about.tscn")

func _on_exit_pressed():
	$ExitDialog.visible = true

func _on_confirm_pressed():
	get_tree().quit()

func _on_cancel_pressed():
	$ExitDialog.visible = false
