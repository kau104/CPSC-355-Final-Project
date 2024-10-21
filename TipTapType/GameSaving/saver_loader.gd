class_name SaverLoader
extends Node

func save_game():
	var saved_game:SavedGame = SavedGame.new()
	
	saved_game.candy2_unlocked = GlobalLock.candy_level2_unlocked
	saved_game.candy3_unlocked = GlobalLock.candy_level3_unlocked
	saved_game.forest2_unlocked = GlobalLock.forest_level2_unlocked
	saved_game.forest3_unlocked = GlobalLock.forest_level3_unlocked
	saved_game.candy_hidden_object = GlobalLock.candy_hidden_object_collected
	
	ResourceSaver.save(saved_game, "user://savegame.tres")

func load_game():
	if not FileAccess.file_exists("user://savegame.tres"):
		return
	var saved_game:SavedGame = load("user://savegame.tres")
	
	GlobalLock.candy_level2_unlocked = saved_game.candy2_unlocked
	GlobalLock.candy_level3_unlocked = saved_game.candy3_unlocked
	GlobalLock.forest_level2_unlocked = saved_game.forest2_unlocked
	GlobalLock.forest_level3_unlocked = saved_game.forest3_unlocked
	GlobalLock.candy_hidden_object_collected = saved_game.candy_hidden_object
	
	
	
