# stats_label.gd attached to node in GameEndScreen scene

extends Label

func _display_stats(correct_words: int, accuracy: float, wpm: float):
	print(StatsController.global_words)
	print("chars\n")
	print(StatsController.global_chars)

	self.text = ("Stats:
	Correct Words: %d / 4\n
	Accuracy: %0.2f%%\n
	Words Per Minute: %0.2f" % [correct_words, accuracy, wpm]
	)


func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file(GlobalLock.currentHub)


func _on_play_again_button_pressed() -> void:
	pass
