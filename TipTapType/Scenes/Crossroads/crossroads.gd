extends Sprite2D

@onready var idle_timer = $IdleTimer
@onready var message_label = $Label

func _ready():
	MusicController.play_music()
	if((GlobalLock._checkCandy_hidden_object_collected() == true)
	and (GlobalLock._checkBeach_hidden_object_collected() == true)
	and (GlobalLock._checkForest_hidden_object_collected() == true)):
		$GoToSecretLevel.show()
	# Hide the label initially
	message_label.visible = false

func _on_idle_timer_timeout():
	message_label.visible = true
	
func _on_gotobeach_pressed():
	var tween: Tween = create_tween()
	tween.tween_property($GoToBeach, "modulate:v", 1.5, 0.01).from(1)
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Beach/BeachWorld.tscn")
	
func _on_mainmenu_pressed():
	SavingLoading.save_game()
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")

func _on_gotocandyland_pressed():
	var tween: Tween = create_tween()
	tween.tween_property($GoToCandyLand, "modulate:v", 1.5, 0.01).from(1)
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/CandyLand/CandyLandWorld.tscn")
	
func _on_gotoforest_pressed():
	var tween: Tween = create_tween()
	tween.tween_property($GoToForest, "modulate:v", 1.5, 0.01).from(1)
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestWorld.tscn")
	
func _on_gototutorial_pressed():
	var tween: Tween = create_tween()
	tween.tween_property($GoToTutorial, "modulate:v", 1.5, 0.01).from(1)
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Tutorial Level/TutorialLevel1.tscn")


func _on_button_pressedSecretLevel() -> void:
	var tween: Tween = create_tween()
	tween.tween_property($GoToSecretLevel, "modulate:v", 1.5, 0.01).from(1)
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/secretlevel.tscn")
	pass # Replace with function body.
