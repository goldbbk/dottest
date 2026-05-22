extends Node2D

@onready var sprite = $Sprite2D
@onready var audio_player = $AudioStreamPlayer2D

func _ready():
	var screen_size = get_viewport().get_visible_rect().size
	sprite.position = screen_size / 2
	audio_player.play()
