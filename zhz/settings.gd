extends Control

func _ready():
	var vol = AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Master"))
	$VolumeSlider.value = vol
	$VolumeLabel.text = "音量: %d%%" % (100 + vol * 2.5)

func _on_volume_slider_value_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)
	$VolumeLabel.text = "音量: %d%%" % (100 + value * 2.5)

func _on_back_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")
