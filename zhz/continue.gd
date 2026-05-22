extends Control

func _ready():
	update_slots()

func update_slots():
	for i in range(3):
		var path = "user://save_%d.save" % (i + 1)
		var label = get_node("SlotContainer/Slot%d/Label" % (i + 1))
		if FileAccess.file_exists(path):
			var file = FileAccess.open(path, FileAccess.READ)
			var saved_name = file.get_line()
			label.text = "存档 {0}: {1}".format([i + 1, saved_name])
		else:
			label.text = "存档 {0} - 空".format([i + 1])

func _on_slot_1_pressed():
	load_save(1)

func _on_slot_2_pressed():
	load_save(2)

func _on_slot_3_pressed():
	load_save(3)

func load_save(slot):
	var path = "user://save_%d.save" % slot
	if FileAccess.file_exists(path):
		# TODO: load saved game
		pass

func _on_back_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")
