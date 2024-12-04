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
var timerLength : int = 40
signal correct_word_submitted
signal text_changed(text: String)
signal exit
signal game_end
var end_screen_instance = preload("res://Scenes/game_end_screen.tscn")
var speech_bubble_instance = preload("res://Scenes/Tutorial Level/SpeechBubble.tscn")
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

	# Set up stat display
	$StatDisplay.clear()
	$StatDisplay.add_text("Correct Words: 0\n")
	$StatDisplay.add_text("Accuracy: 0%\n")
	$StatDisplay.add_text("Words Per Minute: 0\n")
	
	$GameEndScreen.visible = false


	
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
	enterred_word = enterred_word.strip_edges(true, true)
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

func setTimerLength(x):
	timerLength = x
	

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
  # Get reference to parent scene (TutorialRoom)
	if GlobalLock.currentHub == "res://Scenes/Crossroads/crossroads.tscn":
		get_parent().wordTyperidxSetter() # Inc word set in tutorial by one
		get_parent().check()
	if correct_words >= 4:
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
	
	# This took forever and ever -fb
func highlightFinger(char):
	char = char.to_lower()
	match char:
		'a':
			$LeftHand.frame = 5
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 11
		'z':
			$LeftHand.frame = 5
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 26
		'q':
			$LeftHand.frame = 5
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 10
		'1':
			$LeftHand.frame = 5
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 0

		's':
			$LeftHand.frame = 4
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 12
		'x':
			$LeftHand.frame = 4
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 25
		'w':
			$LeftHand.frame = 4
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 9
		'2':
			$LeftHand.frame = 4
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 0

		'd':
			$LeftHand.frame = 3
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 13
		'c':
			$LeftHand.frame = 3
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 24
		'e':
			$LeftHand.frame = 3
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 8
		'3':
			$LeftHand.frame = 3
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 0

		'f':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 15
		'v':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 23
		'r':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 7
		'4','5':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 0
		't':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 6
		'g':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 14
		'b':
			$LeftHand.frame = 2
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 22


		'n':
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 21
		'h': 
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 32
		'y':
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 5
		'6', '7':
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 0
		'u':
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 4
		'j': 
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 31
		'm':
			$LeftHand.frame = 0
			$RightHand.frame = 2
			$RightHand/Keyboard.frame = 20



		',':
			$LeftHand.frame = 0
			$RightHand.frame = 3
			$RightHand/Keyboard.frame = 19
		'k':
			$LeftHand.frame = 0
			$RightHand.frame = 3
			$RightHand/Keyboard.frame = 30
		'i':
			$LeftHand.frame = 0
			$RightHand.frame = 3
			$RightHand/Keyboard.frame = 3
		'8':
			$LeftHand.frame = 0
			$RightHand.frame = 3
			$RightHand/Keyboard.frame = 0

		'.':
			$LeftHand.frame = 0
			$RightHand.frame = 4
			$RightHand/Keyboard.frame = 18
		'l':
			$LeftHand.frame = 0
			$RightHand.frame = 4
			$RightHand/Keyboard.frame = 28
		'o':
			$LeftHand.frame = 0
			$RightHand.frame = 4
			$RightHand/Keyboard.frame = 2
		'9':
			$LeftHand.frame = 0
			$RightHand.frame = 4
			$RightHand/Keyboard.frame = 0

		'p':
			$LeftHand.frame = 0
			$RightHand.frame = 5
			$RightHand/Keyboard.frame = 1
		"'",'"': 
			$LeftHand.frame = 0
			$RightHand.frame = 5
			$RightHand/Keyboard.frame = 29
		'/', ';', '-', '0':
			$LeftHand.frame = 0
			$RightHand.frame = 5
			$RightHand/Keyboard.frame = 0
		'key_enter':
			$LeftHand.frame = 0
			$RightHand.frame = 5
			$RightHand/Keyboard.frame = 27

		' ':
			$LeftHand.frame = 1
			$RightHand.frame = 1
			$RightHand/Keyboard.frame = 16
		_:
			$LeftHand.frame = 0
			$RightHand.frame = 0
			$RightHand/Keyboard.frame = 0
