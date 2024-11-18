extends Node2D
@onready var speech_bubble_scene = preload("res://Scenes/Tutorial Level/SpeechBubble.tscn")

func _ready():
	MusicController.play_tutorialMusic()
	var arr: Array[String] = ["word1", "word2", "word3", "word4"]
	$WordTyper._start(arr)
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Crossroads/crossroads.tscn"


func _on_word_typer_exit():
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")

func show_speech_bubble(text: String, position: Vector2):
	# Instance the speech bubble scene
	var speech_bubble = speech_bubble_scene.instantiate()
	
	# Set the text on the speech bubble
	speech_bubble.get_node("Label").text = text
	
	# Position the speech bubble
	speech_bubble.position = position
	
	# Add the speech bubble to the current scene
	add_child(speech_bubble)
	
	# Optional: Remove it after some time or trigger
	await get_tree().create_timer(3).timeout
	speech_bubble.queue_free()
