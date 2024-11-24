# word_typer.gd
# Main gameplay mechanic: handles the instances of current_word, next_word, game_end_scene

extends Node2D
var wordList : Array[String]
var current_word : String
var upcoming_word : String
var correct_words : int
var enterred_word : String
var characters_typed_succesfully : int
var characters_typed : int
var time_elapsed: float
var timer_started : bool = false
var accuracy : float = 0
var curr_index : int = -1

var gameStopped : bool
const timerLength : int = 20
signal correct_word_submitted
signal text_changed(text: String)
signal exit
signal game_end
var end_screen_instance = preload("res://Scenes/game_end_screen.tscn")
var end_screen = null

func _start(list: Array[String]):
	wordList = list
	correct_words = 0
	enterred_word = ""
	characters_typed_succesfully = 0
	characters_typed = 0
	accuracy = 0
	gameStopped = false
	curr_index = 0
	current_word = wordList.pick_random()
	$CurrentWord.text = current_word
	upcoming_word = wordList.pick_random()
	$UpcomingWord.text = upcoming_word
	highlightFinger(current_word[curr_index])
#	$"Play Timer/Timer".start(timerLength)
	$GameEndScreen.visible = false

func highlightFinger(char):
	char = char.to_lower()
	match char:
		'a', 'z', 'q', '1':
			$LeftHand.frame = 5
			$RightHand.frame = 0
		's', 'x', 'w', '2':
			$LeftHand.frame = 4
			$RightHand.frame = 0
		'd', 'c', 'e', '3':
			$LeftHand.frame = 3
			$RightHand.frame = 0
		'f', 'v', 'r', '4', 't', 'g', 'b', '5':
			$LeftHand.frame = 2
			$RightHand.frame = 0
		'n', 'h', 'y', '6', '7', 'u', 'j', 'm':
			$LeftHand.frame = 0
			$RightHand.frame = 2
		',', 'k', 'i', '8':
			$LeftHand.frame = 0
			$RightHand.frame = 3
		'.', 'l', 'o', '9':
			$LeftHand.frame = 0
			$RightHand.frame = 4
		'/', ';', 'p', '0', "'", '-', 'key_enter':
			$LeftHand.frame = 0
			$RightHand.frame = 5
		' ':
			$LeftHand.frame = 1
			$RightHand.frame = 1
		_:
			$LeftHand.frame = 0
			$RightHand.frame = 0
	
func _unhandled_input(event: InputEvent) -> void:

	if not gameStopped and event is InputEventKey and event.is_pressed() and not event.is_echo():
		if not timer_started:
			$"Play Timer/Timer".start(timerLength)
			timer_started = true
		var typed_event = event as InputEventKey
		if typed_event.get_physical_keycode() == KEY_SHIFT or typed_event.get_physical_keycode() == KEY_TAB:
			return
		curr_index += 1
		if curr_index >= current_word.length():  
			highlightFinger('KEY_ENTER')
		elif curr_index >= 0:
			highlightFinger(current_word[curr_index])
		if typed_event.get_physical_keycode() == KEY_ENTER:
			curr_index = 0
			_on_word_submitted()
			return
		if typed_event.get_physical_keycode() == KEY_BACKSPACE:
			curr_index -= 2
			if curr_index < 0: curr_index = 0
			if curr_index < current_word.length():
				highlightFinger(current_word[curr_index])
			enterred_word = enterred_word.left(enterred_word.length()-1)
			text_changed.emit(enterred_word)
		var key_typed = PackedByteArray([typed_event.unicode]).get_string_from_utf8()
		enterred_word = enterred_word + key_typed
		text_changed.emit(enterred_word)
		
	
func _on_word_submitted():
	if enterred_word == current_word:
		$CorrectSound.play()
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
		highlightFinger(current_word[curr_index])
	else:
		$WrongSound.play()
		var letterStats = $TypingDisplay._on_word_typer_wrong_word_submitted(current_word, enterred_word)
		characters_typed += letterStats[0]
		characters_typed_succesfully += letterStats[1]
		_display_stats()
		get_tree().paused = true
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = false
		enterred_word = ""
		text_changed.emit(enterred_word)
		highlightFinger(current_word[curr_index])

func _on_timer_timeout():
	_game_end()
	
func _on_quit_button_pressed():
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	emit_signal("exit")


func _on_reset_pressed():
	$ClickSound.play()
	timer_started = false
	await get_tree().create_timer(0.25).timeout
	if end_screen:
		end_screen.queue_free()
		end_screen = null
	_start(wordList)

func _on_end_pressed():
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	_game_end()
	
func calcFinalStats():
	var wpm = correct_words
	pass
	
func _display_stats():
	if characters_typed != 0:
		accuracy = float(characters_typed_succesfully*100)/float(characters_typed)
	$StatDisplay.clear()
	$StatDisplay.add_text("Correct Words: %s\n" % correct_words)
	$StatDisplay.add_text("Accuracy: %0.2f%%\n" % accuracy)
	time_elapsed = timerLength - $"Play Timer/Timer".time_left + 1
	$StatDisplay.add_text("Words Per Minute: %d\n" % ((characters_typed_succesfully*60)/(5*time_elapsed)))

func _game_end():
	$VictorySound.play()
	emit_signal("game_end")
	gameStopped = true
	await get_tree().create_timer(0.25).timeout
	_display_stats()
	$"Play Timer/Timer".stop()
	StatsController.global_words += correct_words
	StatsController.global_chars += characters_typed
	StatsController.global_chars_succ += characters_typed_succesfully
	$GameEndScreen/PanelContainer/MarginContainer/VBoxContainer/StatsLabel._display_stats(
		correct_words,
		accuracy,
		(characters_typed_succesfully*60)/(5*time_elapsed)
	)
	$GameEndScreen.visible = true
	$GameEndScreen/PlayAgainButton.visible = true 
	$GameEndScreen/PlayAgainButton.connect("pressed", Callable(self, "_on_play_again_button_pressed"))

	if correct_words > 2:
		# The set function can lookup a string and find the global variable 
		# associated with it, and the second arguement is the new value of the var
		# In every level, declare GlobalLock.nextLevel = "[levelname_level#_unlocked]"
		GlobalLock.set(GlobalLock.nextLevel, true)
		print(GlobalLock.nextLevel)
		if 	GlobalLock.nextLevel == "world_complete":
			print(GlobalLock.nextLevel)
			$GameEndScreen/PanelContainer/MarginContainer/VBoxContainer/GameCompleteLabel.text = "You've defeated this world!
			Congratulations!!"
			return
		$GameEndScreen/PanelContainer/MarginContainer/VBoxContainer/GameCompleteLabel.text = "You Won!\n Go to the Next Level!"
		

func _on_play_again_button_pressed():
# Hide the Play Again button again
	$GameEndScreen/PlayAgainButton.visible = false
	_on_reset_pressed()
