##/************************************************************/
##/* Author:		Kenneth Ly Au edited by Felicity		  */
##/* Creation Date: 9/10/2024 								  */
##/* Course: 		CSC355 010 								  */
##/* Professor: 	Professor Demarco						  */
##/* Assignment: 	Capstone							  	  */
##/* Purpose: 		CandyLand Overworld Control				  */
##/************************************************************/
extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_level_1_btn_pressed() -> void:
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/ForestLevel1.tscn")

func _on_level_2_btn_pressed() -> void:
	if(GlobalLock.checkCandlyLandLevel2Lock() == false):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/CandlyLandLevel2.tscn")

func _on_level_3_btn_pressed() -> void:
	if(GlobalLock.checkCandlyLandLevel2Lock() == false):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/CandlyLandLevel3.tscn")

func _on_exitbtn_pressed() -> void:
	await get_tree().create_timer(0.25).timeout
	MusicController.play_music()
	get_tree().change_scene_to_file("res://crossroads.tscn")
