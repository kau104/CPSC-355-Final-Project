extends Sprite2D

func _ready():
	pass

func _on_crossroads_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://minigame.tscn")
	
func _on_texture_button_pressed():
	SavingLoading.save_game()
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")

func _on_coming_soon_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/CandyLand/CandyLandWorld.tscn")
	
func _on_coming_soon_2_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_candyMusic()
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestWorld.tscn")
	
func _on_button_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Tutorial Level/TutorialLevel1.tscn")
