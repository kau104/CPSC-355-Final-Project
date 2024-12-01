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
	MusicController.play_beachMusic()
	#$AudioStreamPlayer2D.play()
	pause_menu.hide()
	$Control/OneButton.modulate.a = 0
	$Control/TwoButton.modulate.a = 0
	$Control/ThreeButton.modulate.a = 0
	if GlobalLock.beach_hidden_object_collected:
		$BeachKey.visible = false
	# Update progress bar
	if GlobalLock.beach_world_completed:
		$ProgressBar.texture = PROGRESS3
		PBC1.show()
	elif GlobalLock.beach_level3_unlocked:
		$ProgressBar.texture = PROGRESS2
	elif GlobalLock.beach_level2_unlocked:
		$ProgressBar.texture = PROGRESS1
	else:
		$ProgressBar.texture = PROGRESS0
	# Add currentHub update for quit to work on stats endscreen
	GlobalLock.currentHub = "res://Scenes/Beach/BeachWorld.tscn"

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
	$Control/OneButton.modulate = Color(0,2,0,.65)

func _on_one_button_mouse_exited() -> void:
	$Control/OneButton.modulate.a = 0

func _on_one_button_pressed() -> void:
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Beach/BeachLevel1.tscn")



func _on_two_button_mouse_entered() -> void:
	if(GlobalLock.beach_level2_unlocked):
		$Control/TwoButton.modulate = Color(0,2,0,.65)
	else: $Control/TwoButton.modulate = Color(2.08,.18,0,.69)

func _on_two_button_mouse_exited() -> void:
	$Control/TwoButton.modulate.a = 0

func _on_two_button_pressed() -> void:
	if(GlobalLock.beach_level2_unlocked):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/Beach/BeachLevel2.tscn")
	else:
		$ErrorSound.play()



func _on_three_button_mouse_entered() -> void:
	if(GlobalLock.beach_level3_unlocked):
		$Control/ThreeButton.modulate = Color(0,2,0,.65)
	else: $Control/ThreeButton.modulate = Color(2.08,.18,0,.69)
func _on_three_button_mouse_exited() -> void:
	$Control/ThreeButton.modulate.a = 0

func _on_three_button_pressed() -> void:
	if(GlobalLock.beach_level3_unlocked):
		await get_tree().create_timer(0.25).timeout
		get_tree().change_scene_to_file("res://Scenes/Beach/BeachLevel3.tscn")
	else:
		$ErrorSound.play()


func _on_beach_key_pressed() -> void:
	$BeachKey.visible = false
	GlobalLock.beach_hidden_object_collected = true
	$DingSoundEffect.play()


func _on_beach_key_mouse_entered() -> void:
	$BeachKey.modulate = Color(2,1.2,1.6,1)

func _on_beach_key_mouse_exited() -> void:
	$BeachKey.modulate = Color(1,1,1,1)
