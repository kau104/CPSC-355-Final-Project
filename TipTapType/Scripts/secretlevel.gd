#************************************************************/
#* Author:          Kenneth Ly Au                           */
#* Creation Date:   10/31/2024                              */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         Secretlevel.gd	                        */
#************************************************************/
extends Node2D

# Input and displayed words
var word_label
var player_input
var random = RandomNumberGenerator.new()
var lives = 3
#set up for the pause menu
@onready var pause_menu = $PauseMenu
var paused = false

# Edited by Kenneth Ly Au
# Change the original word list to simple candy words
var word_list: Array[String] = []

#If the player presses "esc" key, bring up the pause menu
func _process(delta):
	if(Input.is_action_just_pressed("pause")):
		pauseMenu()
		
func pauseMenu():
	if(paused):
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
	paused = !paused
	
#resets the sprite when the word is type correctly
#func reset_sprite() -> void:
	#if(path_follow == null):
		#print("error at reset_sprite()")
	#else:	
		#path_follow.set_progress(0)  # Reset the PathFollow2D to the beginning of the path

#reads user input, does something when input is correct or wrong
	
func _ready():
	MusicController.play_secretLevelMusic()
	populateList()
	var wordTyper = $WordTyperSecret
	wordTyper._start(word_list)
	GlobalLock.currentHub = "res://Scenes/Crossroads/crossroads.tscn"

	
#populates local word array with the data base file
func populateList():
	word_list = GlobalWordList.secret_word_list
	
	
func _on_word_typer_exit():
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")


func _on_area_2d_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_exit_btn_pressed() -> void:
	$Click_Sound.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")
	
