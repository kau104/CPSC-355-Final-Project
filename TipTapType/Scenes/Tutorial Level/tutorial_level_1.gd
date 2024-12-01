extends Node2D
@onready var speech_bubble_scene = preload("res://Scenes/Tutorial Level/SpeechBubble.tscn")
var text_list1: Array[String] = ['Hi! Welcome to my Kingdom! \nMy name is King Purrsworth.',
	"Let's teach you to type!", "Place your left fingers on the 'a', 's', 'd', and 'f' keys.", "And with your right hand, 
	place your right fingers on the 'j', 'k','l', and ';' keys.", "This is called the home row, you will always return 
	your fingers here after typing other letters.", "You can also reach the 'g' with the left index, 
	the 'h' with the right, and the space bar with your 
	thumbs and the apostrophe ( ' ) with your right pinky.", 
	"Streeeetch your right pinky 
	to get to the Backspace and Enter keys.", 
	"Let's practice typing letters the home row!
	Look at the keyboard and the hands at the 
	bottom of the screen to use the correct finger.", "If you're done practicing, press the end button."] 
var text_list2: Array[String] = ["Now, let's try the top row. Move your left pinky up to 
the 'q' while keeping the others on the home row.", "Remember to move it back after you press the letter", "The left ring finger reaches the 'w', 
the middle reaches 'e' and index reaches 'r' and 't'.", "For the left hand, the index
reaches 'y' and 'u', the middle 'i', the ring 'o' 
and the pinky 'p'.", "Try it out!"]
var text_list3: Array[String] = ["Lastly, the bottom row. With your left hand, reach 
the 'z' with the pinky, the 'x' with the ring finger, the 'c' 
with the middle, and the 'v' and 'b' with the index.", "With your right hand, reach the 'n' and 'm' with your index,
the comma ( , ) with your ring, and the 
period ( . ) with your pinky"]
var text_list4: Array[String] = ['To make capital letters, hold down one of the 
shift keys with your pinky, then press 
the letter to want to make capital.']
var text_list5: Array[String] = ["Great job!
You're ready for the adventure!
Click 'Quit' to explore the other lands of this kingdom.","Good luck!"]
var list_list = [text_list1, text_list2, text_list3, text_list4, text_list5]
var idx = 0
var speech_bubble
var wordTyperidx = 0
var arr1: Array[String] = ['a','s','d','f','g','h','j','k','l']
var arr2: Array[String] = ['q','w','e','r','t','y','u','i','o','p']
var arr3: Array[String] = ['z','x','c','v','b','n','m',',','.']
var arr4: Array[String] = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 
'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z']
var arr5: Array[String] = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 
	'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z']

var arrarr = [arr1,arr2,arr3,arr4,arr5]

func _ready():
	MusicController.play_tutorialMusic()

	idx = 0
	$WordTyper.setTimerLength(300)
	$WordTyper._start(arrarr[wordTyperidx])
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Crossroads/crossroads.tscn"
	print(idx)
	print(list_list)
	print(list_list[idx])
	show_speech_bubble(list_list[idx])


func wordTyperidxSetter():
	print('setting')
	if(wordTyperidx < 4):
		wordTyperidx += 1

	$WordTyper._start(arrarr[wordTyperidx])

func _on_word_typer_exit():
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")

func show_speech_bubble(text_list):
	# Instance the speech bubble scene
	speech_bubble = speech_bubble_scene.instantiate()
	speech_bubble.set_text_list(text_list)
	# Position the speech bubble
	speech_bubble.position = Vector2(320,10)
	idx += 1
	add_child(speech_bubble)
	
func check():
	print('checking')
	
	if idx < list_list.size():
		print('idx is less than size')
		show_speech_bubble(list_list[idx])
