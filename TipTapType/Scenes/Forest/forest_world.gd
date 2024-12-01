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
@onready var PBC1 = $ProgressBarCrown
var paused = false
const PROGRESS0 = preload("res://textures/Progress Bar/ProgressBar0.png")
const PROGRESS1 = preload("res://textures/Progress Bar/ProgressBar33.png")
const PROGRESS2 = preload("res://textures/Progress Bar/ProgressBar66.png")
const PROGRESS3 = preload("res://textures/Progress Bar/ProgressBar99.99.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$Button.visible = false
	MusicController.play_forestMusic()
	if GlobalLock.forest_hidden_object_collected:
		$ForestKey.visible = false
	pause_menu.hide()
	$Control/OneButton.modulate.a = 0
	$Control/ThreeButton.modulate.a = 0
	$Control/TwoButton.modulate.a = 0
	# Update progress bar
	if GlobalLock.forest_world_completed:
		$ProgressBar.texture = PROGRESS3
		PBC1.show()
	elif GlobalLock.forest_level3_unlocked:
		$ProgressBar.texture = PROGRESS2
	elif GlobalLock.forest_level2_unlocked:
		$ProgressBar.texture = PROGRESS1
	else:
		$ProgressBar.texture = PROGRESS0
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Forest/ForestWorld.tscn"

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

func _on_exitbtn_pressed() -> void:
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")

func _on_one_button_mouse_entered() -> void:
	$Control/OneButton.modulate = Color(2,3,2,1)

func _on_one_button_mouse_exited() -> void:
	$Control/OneButton.modulate = Color(1,1,1,1)

func _on_one_button_pressed() -> void:
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestLevel1.tscn")



func _on_two_button_mouse_entered() -> void:
	if(GlobalLock.forest_level2_unlocked):
		$Control/TwoButton.modulate = Color(2,3,2,1)
	else: $Control/TwoButton.modulate = Color(13, 1, 0, 1)

func _on_two_button_mouse_exited() -> void:
	$Control/TwoButton.modulate = Color(1,1,1,1)

func _on_two_button_pressed() -> void:
	if(GlobalLock.forest_level2_unlocked):
		$ClickSound.play()
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/Forest/ForestLevel2.tscn")
	else:
		$ErrorSound.play()




func _on_three_button_mouse_entered() -> void:
	if(GlobalLock.forest_level3_unlocked):
		$Control/ThreeButton.modulate = Color(2,3,2,1)
	else: $Control/ThreeButton.modulate = Color(13, 1, 0, 1)
func _on_three_button_mouse_exited() -> void:
	$Control/ThreeButton.modulate = Color(1,1,1,1)

func _on_three_button_pressed() -> void:
	if(GlobalLock.forest_level3_unlocked):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/Forest/ForestLevel3.tscn")
	else:
		$ErrorSound.play()


func _on_forest_key_pressed() -> void:
	$ForestKey.visible = false
	GlobalLock.forest_hidden_object_collected = true
	$DingSoundEffect.play()


func _on_forest_key_mouse_entered() -> void:
	$ForestKey.modulate = Color(2,3,2,.65)


func _on_forest_key_mouse_exited() -> void:
	$ForestKey.modulate = Color(1,1,1,1)


func _on_button_pressed() -> void:
	GlobalLock.candy_level2_unlocked = true
	GlobalLock.candy_level3_unlocked = true
	GlobalLock.candy_world_completed = true

	GlobalLock.forest_level2_unlocked = true
	GlobalLock.forest_level3_unlocked = true
	GlobalLock.forest_world_completed = true

	GlobalLock.beach_level2_unlocked = true
	GlobalLock.beach_level3_unlocked = true
	GlobalLock.beach_world_completed = true
