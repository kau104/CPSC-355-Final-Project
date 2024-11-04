#************************************************************/
#* Author:          Anthony Alexi?                          */
#* Edited By:       Kenneth Ly Au                           */
#* Creation Date:   9/10/2024                               */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         CandyLand Level 1                       */
#************************************************************/
extends Node

# Input and displayed words
var word_label
var player_input
var random = RandomNumberGenerator.new()

#set up for the pause menu
@onready var pause_menu = $PauseMenu
var paused = false

#key word to search for
var search_str = "CandyLandLevel1"  # The string you're searching for
# Edited by Kenneth Ly Au
# Change the original word list to simple candy words
var word_list: Array[String] = []

func pauseMenu():
	if(paused):
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
	paused = !paused

#If the player presses "esc" key, bring up the pause menu
func _process(delta):
	if(Input.is_action_just_pressed("pause")):
		pauseMenu()
	
func _ready():
	MusicController.play_candyMusic()
	populateList()
	$WordTyper._start(word_list)
	# Generically unlocks the next level on completion
	GlobalLock.nextLevel = "candy_level2_unlocked"
	

#this function contructs strings, char by char, until the level's word list is completed
#not elegant but it works
func populateList():
	word_list = GlobalWordList.candyland1_word_list
	#var file = FileAccess.open("res://Database/wordList.txt", FileAccess.READ)
	#if(file == null):  # Check if the file exists
		#return -1
	#else:
		##search for the beginning of the word list of a certain level
		#var line = file.get_line().strip_edges() 
		#print("file name = " + line)
		#while(line != search_str): 
			##file.get_line().strip_edges() 
			#line = file.get_line().strip_edges() 
			#print("line = " + line)
			##await get_tree().create_timer(0.99).timeout
			#if(line == search_str):
				#break
		##once found the beginning of the level, append to the local level list
		#while(line != "eol"):
			##line = file.get_line().strip_edges()
			#line = file.get_line().strip_edges() 
			#if line == "eol":
				#break
			#word_list.append_array(line.split(" "))
			##word_list.push_back(line)
			#print(word_list)
	#file.close()

# Edited by Kenneth Ly Au
# Added delays and exit condition
func end_game():
	GlobalLock.candy_level2_unlocked = true
	get_tree().change_scene_to_file("res://Scenes/CandyLand/CandyLandWorld.tscn")
	
func _on_word_typer_exit():
	$ClickSound.play()
	get_tree().change_scene_to_file("res://Scenes/CandyLand/CandyLandWorld.tscn")
