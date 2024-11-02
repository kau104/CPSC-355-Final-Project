##/************************************************************/
##/* Author:		Kenneth Ly Au edited by Felicity		  */
##/* Creation Date: 9/10/2024 								  */
##/* Course: 		CSC355 010 								  */
##/* Professor: 	Professor Demarco						  */
##/* Assignment: 	Capstone							  	  */
##/* Purpose: 		CandyLand Overworld Control				  */
##/************************************************************/
extends Node

#variables use to access and use PauseMenu Script
@onready var pause_menu = $PauseMenu
var paused = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause_menu.hide()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("pause")):
		pauseMenu()

#uses the pause men script. 1 or true is pause 
func pauseMenu():
	if paused:
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
	paused = !paused
		
func _on_level_1_btn_pressed() -> void:
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestLevel1.tscn")

func _on_level_2_btn_pressed() -> void:
	if(GlobalLock.forest_level2_unlocked):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/CandlyLandLevel2.tscn")

func _on_level_3_btn_pressed() -> void:
	if(GlobalLock.forest_level3_unlocked):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/CandlyLandLevel3.tscn")

func _on_exitbtn_pressed() -> void:
	await get_tree().create_timer(0.25).timeout
	MusicController.play_music()
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")
