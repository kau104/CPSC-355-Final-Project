class_name SaverLoader
extends Node

func save_game():
	var saved_game:SavedGame = SavedGame.new()
	
	saved_game.candy2_unlocked = GlobalLock.candy_level2_unlocked
	saved_game.candy3_unlocked = GlobalLock.candy_level3_unlocked
	saved_game.candy_world_done = GlobalLock.candy_world_completed
	saved_game.forest2_unlocked = GlobalLock.forest_level2_unlocked
	saved_game.forest3_unlocked = GlobalLock.forest_level3_unlocked
	saved_game.forest_world_done = GlobalLock.forest_world_completed
	saved_game.beach2_unlocked = GlobalLock.beach_level2_unlocked
	saved_game.beach3_unlocked = GlobalLock.beach_level3_unlocked
	saved_game.beach_world_done = GlobalLock.beach_world_completed
	saved_game.candy_hidden_object = GlobalLock.candy_hidden_object_collected
	saved_game.beach_hidden_object = GlobalLock.beach_hidden_object_collected
	saved_game.forest_hidden_object = GlobalLock.forest_hidden_object_collected
	saved_game.global_words = StatsController.global_words
	saved_game.global_chars = StatsController.global_chars
	saved_game.global_chars_succ = StatsController.global_chars_succ
	ResourceSaver.save(saved_game, "user://savegame.tres")

func load_game():
	if not FileAccess.file_exists("user://savegame.tres"):
		return
	var saved_game:SavedGame = load("user://savegame.tres")
	
	GlobalLock.candy_level2_unlocked = saved_game.candy2_unlocked
	GlobalLock.candy_level3_unlocked = saved_game.candy3_unlocked
	GlobalLock.candy_world_completed = saved_game.candy_world_done
	GlobalLock.forest_level2_unlocked = saved_game.forest2_unlocked
	GlobalLock.forest_level3_unlocked = saved_game.forest3_unlocked
	GlobalLock.forest_world_completed = saved_game.forest_world_done
	GlobalLock.beach_level2_unlocked = saved_game.beach2_unlocked
	GlobalLock.beach_level3_unlocked = saved_game.beach3_unlocked
	GlobalLock.beach_world_completed = saved_game.beach_world_done
	GlobalLock.candy_hidden_object_collected = saved_game.candy_hidden_object
	GlobalLock.beach_hidden_object_collected = saved_game.beach_hidden_object
	GlobalLock.forest_hidden_object_collected = saved_game.forest_hidden_object
	StatsController.global_words = saved_game.global_words
	StatsController.global_chars = saved_game.global_chars
	StatsController.global_chars_succ = saved_game.global_chars_succ


func new_game():
	GlobalLock.candy_level2_unlocked = false
	GlobalLock.candy_level3_unlocked = false
	GlobalLock.candy_world_completed = false
	GlobalLock.forest_level2_unlocked = false
	GlobalLock.forest_level3_unlocked = false
	GlobalLock.forest_world_completed = false
	GlobalLock.beach_level2_unlocked = false
	GlobalLock.beach_level3_unlocked = false
	GlobalLock.beach_world_completed = false
	GlobalLock.candy_hidden_object_collected = false
	GlobalLock.forest_hidden_object_collected = false
	GlobalLock.beach_hidden_object_collected = false
	StatsController.global_chars_succ = 0
	StatsController.global_chars = 0
	StatsController.global_words = 0
