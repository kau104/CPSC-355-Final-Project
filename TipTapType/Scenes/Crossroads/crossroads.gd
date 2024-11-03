extends Sprite2D

func _ready():
	MusicController.play_menu_music()
	pass

func _on_gotobeach_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Beach/BeachWorld.tscn")
	
func _on_mainmenu_pressed():
	SavingLoading.save_game()
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")

func _on_gotocandyland_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/CandyLand/CandyLandWorld.tscn")
	
func _on_gotoforest_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestWorld.tscn")
	
func _on_gototutorial_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Tutorial Level/TutorialLevel1.tscn")
