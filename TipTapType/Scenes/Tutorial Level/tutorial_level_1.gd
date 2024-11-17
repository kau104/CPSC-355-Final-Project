extends Node2D

func _ready():
	MusicController.play_tutorialMusic()
	var arr: Array[String] = ["word1", "word2", "word3", "word4"]
	$WordTyper._start(arr)
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Crossroads/crossroads.tscn"


func _on_word_typer_exit():
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")
