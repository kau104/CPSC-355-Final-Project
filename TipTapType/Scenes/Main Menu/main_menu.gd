extends MarginContainer

func _ready():
	MusicController.play_musicFirstTime()

func _on_load_game_pressed():
	SavingLoading.load_game()
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")

func _on_quit_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().quit()

func _on_settings_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/settings.tscn")

func _on_new_game_pressed():
	SavingLoading.new_game()
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://Scenes/Tutorial Level/TutorialLevel1.tscn")
