extends Node2D
var wordList : Array[String]
var current_word : String
var upcoming_word : String
var correct_words : int
var enterred_word : String
var characters_typed_succesfully : int
var characters_typed : int
var gameStopped : bool
const timerLength : int = 60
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
		get_tree().paused = true
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = false
		enterred_word = ""
		text_changed.emit(enterred_word)


func _on_timer_timeout():
	gameStopped = true
	$StatDisplay.add_text("Correct Words: %s\n" % correct_words)
	$StatDisplay.add_text("Total Letters: %d\n" % characters_typed)
	$StatDisplay.add_text("Correct Letters: %d\n" % characters_typed_succesfully)
	StatsController.correct_words = correct_words
	StatsController.characters_typed = characters_typed
#	StatsController.characters_typed_successfully = characters_typed_succesfully
	
func _on_quit_button_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	MusicController.play_music()
	get_tree().change_scene_to_file("res://crossroads.tscn")


func _on_reset_pressed():
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.25).timeout
	if end_screen:
		end_screen.queue_free()
		end_screen = null
	_ready()


func _on_end_pressed():
	$AudioStreamPlayer2D.play()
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
