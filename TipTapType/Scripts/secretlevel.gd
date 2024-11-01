#************************************************************/
#* Author:          Kenneth Ly Au                           */
#* Creation Date:   10/31/2024                              */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         Secretlevel.gd	                        */
#************************************************************/
extends Node2D

@onready var word_label= get_node("Control/Path2D/PathFollow2D/Label")
@onready var player_input = get_node("LineEdit")
@onready var path_follow = get_node("Control/Path2D/PathFollow2D")  # Adjust the path as needed
var search_str = "SecretLevel"
var passWord = "HelloWorld"
var word_list = []
var random = RandomNumberGenerator.new()
var winCondition = 3
var points = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	populateList()
	start_new_word()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset_sprite() -> void:
	if(path_follow == null):
		print("error at reset_sprite()")
	else:	
		path_follow.set_progress(0)  # Reset the PathFollow2D to the beginning of the path
	
func _on_line_edit_text_submitted(new_text: String) -> void:
	if(new_text == word_label.text):
		if(points != winCondition):
			word_label.text = "JohnDoe"
			start_new_word()
			points = points + 1	
		else:
			get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")
	else:
		$Damage_Error.play()
		

func populateList():
	var file = FileAccess.open("res://Database/wordList.txt", FileAccess.READ)
	if(file == null):  # Check if the file exists
		return -1
	else:
		#search for the beginning of the word list of a certain level
		var line = file.get_line().strip_edges() 
		while(line != search_str): 
			#file.get_line().strip_edges() 
			line = file.get_line().strip_edges() 
			#await get_tree().create_timer(0.99).timeout
			if(line == search_str):
				break
		#once found the beginning of the level, append to the local level list
		while(line != "eol"):
			#line = file.get_line().strip_edges()
			line = file.get_line().strip_edges() 
			#word_list.append_array(line.split(" "))
			word_list.push_back(line)
	file.close()
		
func start_new_word():
	# Choose a random word from the word_list array
	word_label.text = word_list[random.randi_range(0, word_list.size() - 2)]
