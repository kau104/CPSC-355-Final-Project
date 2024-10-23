##/************************************************************/
##/* Author:		Kenneth Ly Au 							  */
##/* Creation Date: 10/20/2024 								  */
##/* Course: 		CSC355 010 								  */
##/* Professor: 	Professor Demarco						  */
##/* Assignment: 	Capstone							  	  */
##/* Purpose: 		PauseMenu Control						  */
##/************************************************************/
extends Control

#Find the correct scene and set it equal to main
@onready var main = $"../"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#button, on pressed resume game
func _on_resume_pressed() -> void:
	$AudioStreamPlayer2D.play()
	main.pauseMenu()
#button, on pressed exit the program game
func _on_quit_pressed() -> void:
	$AudioStreamPlayer2D.play()
	get_tree().quit()
