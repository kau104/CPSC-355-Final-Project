extends Node2D
@onready var speech_bubble_scene = preload("res://Scenes/Tutorial Level/SpeechBubble.tscn")
@onready var text_list1: Array[String] = ['Hi! Welcome to my Kingdom! \nMy name is King Purrsworth.',
	"Let's teach you to type!", "Place your left fingers on the 'a', 's', 'd', and 'f' keys.", "And with your right hand, 
	place your right fingers on the 'j', 'k','l', and ';' keys.", "This is called the home row, you will always return 
	your fingers here after typing other letters.", "Let's try it out!"] 
@onready var text_list2: Array[String] = ['testing 2']
func _ready():
	MusicController.play_tutorialMusic()
	var arr: Array[String] = ['a','s','d','f','j','k','l']
	$WordTyper.setTimerLength(300)
	$WordTyper._start(arr)
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Crossroads/crossroads.tscn"
	show_speech_bubble(text_list1)


func _on_word_typer_exit():
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")

func show_speech_bubble(text_list):
	# Instance the speech bubble scene
	var speech_bubble = speech_bubble_scene.instantiate()
	speech_bubble.set_text_list(text_list)
	# Position the speech bubble
	speech_bubble.position = position
	
	add_child(speech_bubble)
	
