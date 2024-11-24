extends PanelContainer


# Called when the node enters the scene tree for the first time.

var accuracy : float = 0
var wpm : float = 0


func _ready():
	print('ready!')
	if StatsController.global_chars > 0:
		accuracy = 100 * StatsController.global_chars_succ/StatsController.global_chars_succ
	_display_stats(StatsController.global_words,accuracy,wpm)

func _display_stats(correct_words: int, accuracy: float, wpm: float):
	print(StatsController.global_words)
	print("chars\n")
	print(StatsController.global_chars)

	$MarginContainer/VBoxContainer/StatsLabel.text = ("Stats:\n
	Correct Words: %d\n
	Accuracy: %0.2f%%\n
	Words Per Minute: %0.2f" % [correct_words, accuracy, wpm]
	)



func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")


func _on_play_again_button_pressed() -> void:
	pass


func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")
