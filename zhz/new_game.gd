extends Control

func _on_start_pressed():
	var char_name = $NameInput.text.strip_edges()
	if char_name == "":
		$NameInput.text = ""
		$NameInput.placeholder_text = "请输入有效名称！"
		return
	$NameInput.text = ""
	# TODO: start game with this character name
	pass

func _on_back_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")
