#************************************************************/
#* Author:          Anthony Alexi?                          */
#* Edited By:       Kenneth Ly Au                           */
#* Creation Date:   9/10/2024                               */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         CandyLand Level 1                       */
#************************************************************/
extends Label

#variables
var heartCount = 3
@onready var heart1 = get_parent().get_parent().get_parent().get_parent().get_node("Heart1")
@onready var heart3 = get_parent().get_parent().get_parent().get_parent().get_node("Heart2")
@onready var heart2 = get_parent().get_parent().get_parent().get_parent().get_node("Heart3")
@onready var parent = get_parent() as PathFollow2D
@onready var damageSound = get_parent().get_parent().get_parent().get_parent().get_node("Damage_Error")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

#Used to move the sprite. The sprite follows a path object by some x speed
func _physics_process(delta):
	if parent is PathFollow2D:
		parent.set_progress(parent.get_progress() + 210 * delta)
	#if Input.is_action_just_pressed("ui_accept"):
		#get_tree().reload_current_scene()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Collision detection function, remove a heart if collision detected
func _on_area_2d_area_entered(area: Area2D) -> void:
	damageSound.play()
	if(heartCount == 3):
		heart3.hide()
		heartCount = heartCount - 1
	elif(heartCount == 2):
		heart2.hide()
		heartCount = heartCount - 1
	else:
		heart1.hide()
		MusicController.play_music()
		get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")
	pass # Replace with function body.
