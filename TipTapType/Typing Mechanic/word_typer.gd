extends Node2D
var wordList : Array[String]
var current_word : String
var upcoming_word : String
var correct_words : int
var enterred_word : String
var characters_typed_succesfully : int
var characters_typed : int

var gameStopped : bool
const timerLength : int = 20
signal correct_word_submitted
signal text_changed(text: String)
var end_screen_instance = preload("res://Scenes/game_end_screen.tscn")
var end_screen = null

# Called when the node enters the scene tree for the first time.
func _ready():
	MusicController.play_tutorialMusic()
	wordList = ["word1", "word2", "word3", "word4"]
	correct_words = 0
	enterred_word = ""
	characters_typed_succesfully = 0
	characters_typed = 0
	gameStopped = false
	
	current_word = wordList.pick_random()
	$CurrentWord.text = current_word
	upcoming_word = wordList.pick_random()
	$UpcomingWord.text = upcoming_word

	$"Play Timer/Timer".start(timerLength)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

	
func _unhandled_input(event: InputEvent) -> void:
	if not gameStopped and event is InputEventKey and event.is_pressed() and not event.is_echo():
		var typed_event = event as InputEventKey
		if typed_event.get_physical_keycode() == KEY_ENTER:
			_on_word_submitted()
			return
		if typed_event.get_physical_keycode() == KEY_BACKSPACE:
			enterred_word = enterred_word.left(enterred_word.length()-1)
			text_changed.emit(enterred_word)
		var key_typed = PackedByteArray([typed_event.unicode]).get_string_from_utf8()
		enterred_word = enterred_word + key_typed
		text_changed.emit(enterred_word)
		
	
func _on_word_submitted():
	if enterred_word == current_word:
		correct_words += 1
		characters_typed_succesfully += current_word.length()
		characters_typed += current_word.length()
		_display_stats()
		current_word = upcoming_word
		$CurrentWord.text = upcoming_word
		upcoming_word = wordList.pick_random()
		$UpcomingWord.text = upcoming_word
		enterred_word = ""
		text_changed.emit(enterred_word)
	else:
		var letterStats = $TypingDisplay._on_word_typer_wrong_word_submitted(current_word, enterred_word)
		characters_typed += letterStats[0]
		characters_typed_succesfully += letterStats[1]
		_display_stats()
		get_tree().paused = true
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = false
		enterred_word = ""
		text_changed.emit(enterred_word)


func _on_timer_timeout():
	gameStopped = true
	_display_stats()
	StatsController.correct_words = correct_words
	StatsController.characters_typed = characters_typed
#	StatsController.characters_typed_successfully = characters_typed_succesfully
	
func _on_quit_button_pressed():
	await get_tree().create_timer(0.25).timeout
	MusicController.play_music()
	get_tree().change_scene_to_file("res://Scenes/Crossroads/crossroads.tscn")


func _on_reset_pressed():
	await get_tree().create_timer(0.25).timeout
	if end_screen:
		end_screen.queue_free()
		end_screen = null
	_ready()


func _on_end_pressed():
	await get_tree().create_timer(0.25).timeout
	$"Play Timer/Timer".stop()
	$"Play Timer/Timer".emit_signal("timeout")
	if end_screen:
		end_screen.queue_free()
	end_screen = end_screen_instance.instantiate()
	add_child(end_screen)
	
func calcFinalStats():
	var wpm = correct_words
	pass
	
func _display_stats():
	$StatDisplay.clear()
	$StatDisplay.add_text("Correct Words: %s\n" % correct_words)
	$StatDisplay.add_text("Accuracy: %.2f%%\n" % (float(characters_typed_succesfully*100)/float(characters_typed)))
	time_elapsed = timerLength - $"Play Timer/Timer".time_left + 1
	$StatDisplay.add_text("Words Per Minute: %d\n" % ((characters_typed_succesfully*60)/(5*time_elapsed)))

func _game_end():
	emit_signal("game_end")
	gameStopped = true
	await get_tree().create_timer(0.25).timeout
	_display_stats()
	$"Play Timer/Timer".stop()
	$GameEndScreen/PanelContainer/MarginContainer/VBoxContainer/StatsLabel._display_stats(
		correct_words,
		(float(characters_typed_succesfully*100)/float(characters_typed)),
		(characters_typed_succesfully*60)/(5*time_elapsed)
	)
	$GameEndScreen.visible = true
	if correct_words > 2:
		# the set function can lookup a string and find the global variable 
		# Associated with it, and the second arguement is the new value of the var
		# In every level, declare GlobalLock.nextLevel = "[levelname_level#_unlocked]"
		GlobalLock.set(GlobalLock.nextLevel, true)
