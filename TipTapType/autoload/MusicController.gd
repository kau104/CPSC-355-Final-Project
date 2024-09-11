extends Node

var menuMusic = load("res://Sound/732088__gregorquendel__tchaikovsky-the-seasons-12-december-christmas.mp3")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Music.stream = menuMusic

func play_music():
		if !$Music.playing:
			$Music.stream = menuMusic
			$Music.play()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
