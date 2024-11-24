extends PanelContainer

var accuracy : float = 0
var pages : float = 0
var novels : float = 0


func _ready():
	print('ready!')
	if StatsController.global_chars > 0:
		accuracy = 100 * StatsController.global_chars_succ/StatsController.global_chars
		pages = StatsController.global_chars/1250.0
		novels = pages/200
		
	_display_stats(StatsController.global_words,accuracy,pages, novels)

func _display_stats(correct_words: int, accuracy: float, pages: float, novels: float):
	print(StatsController.global_words)
	print("chars\n")
	print(StatsController.global_chars)

	$MarginContainer/VBoxContainer/StatsLabel.text = ("
	Correct Words: %d\n
	Accuracy: %0.2f%%\n
	Pages Written: %0.4f\n
	Novels Written: %0.8f" % [correct_words, accuracy, pages, novels]
	)



func _on_quit_button_pressed() -> void:
	pass


func _on_play_again_button_pressed() -> void:
	pass


func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main Menu/main_menu.tscn")
