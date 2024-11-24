#************************************************************/
#* Author:          Sheets, Arman	                        */
#* Edited By:       Kenneth Ly Au                           */
#* Creation Date:   9/10/2024                               */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         word_typerSecret                        */
#************************************************************/
extends Node2D
var wordList : Array[String]
var current_word : String
var upcoming_word : String
var correct_words : int
var enterred_word : String
var characters_typed_succesfully : int
var characters_typed : int
var time_elapsed: float
var accuracy : float = 0

var gameStopped : bool
const timerLength : int = 20
signal correct_word_submitted
signal text_changed(text: String)
signal exit
signal game_end
var end_screen_instance = preload("res://Scenes/game_end_screen.tscn")
var end_screen = null

#* Edited:	Kenneth Ly Au											*/
#* Changes:	Used to keep track of lives count and first is for the	*/
#* 			stats screen.											*/
var lives = 3
var first = true
#* Edited:	Kenneth Ly Au											*/
#* Changes:	Had to change the path for Current Word					*/
#* 			Because current word is now a child of path2d			*/
func _start(list: Array[String]):
	wordList = list
	correct_words = 0
	enterred_word = ""
	characters_typed_succesfully = 0
	characters_typed = 0
	gameStopped = false
	
	current_word = wordList.pick_random()
	$Path2D/PathFollow2D/CurrentWord.text = current_word
	upcoming_word = wordList.pick_random()
	$UpcomingWord.text = upcoming_word

	$"Play Timer/Timer".start(timerLength)
	$GameEndScreen.visible = false

	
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
		
#* Edited:	Kenneth Ly Au									*/
#* Changes:	Had to change the path for Current Word			*/
#* 			Because current word is now a child of path2d	*/
#* 			Also added $Path2D syntax, that resets the		*/
#* 			object on the path								*/
func _on_word_submitted():
	if enterred_word == current_word:
		$Path2D/PathFollow2D.set_progress(0)
		$CorrectSound.play()
		correct_words += 1
		characters_typed_succesfully += current_word.length()
		characters_typed += current_word.length()
		_display_stats()
		current_word = upcoming_word
		$Path2D/PathFollow2D/CurrentWord.text = upcoming_word
		upcoming_word = wordList.pick_random()
		$UpcomingWord.text = upcoming_word
		enterred_word = ""
		text_changed.emit(enterred_word)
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


func _on_timer_timeout():
	_game_end()
	
func _on_quit_button_pressed():
	$ClickSound.play()
	await get_tree().create_timer(0.25).timeout
	emit_signal("exit")


func _on_reset_pressed():
	$ClickSound.play()
		# Reset the lives and show all hearts again
	lives = 3
#	print(lives, ' lives left')
	first = true
	$Path2D/PathFollow2D.set_progress(0)
	$Heart1.show()
	$Heart2.show()
	$Heart3.show()
	
	await get_tree().create_timer(0.25).timeout
	if end_screen:
		end_screen.queue_free()
		end_screen = null
	_start(wordList)
	$"Play Timer/Timer".stop()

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

#* Edited:	Kenneth Ly Au									*/
#* Changes:	Added the if, so that it doesn't always try to	*/
#*			display the stats scene							*/
# We don't need the if anymore because _on_area_2d_area_entered gets returned
# when gameStopped is true
func _game_end():
#	if(first == true):
		first = false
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
			$GameEndScreen/PanelContainer/MarginContainer/VBoxContainer/GameCompleteLabel.text = "You've defeated this world!
			Congratulations!!"

func _on_play_again_button_pressed():
# Hide the Play Again button again
	$GameEndScreen/PlayAgainButton.visible = false
	_on_reset_pressed()


#* Added:	Kenneth Ly Au												*/
#* Notes:	This is the collision box detection. If the box collision	*/
#*			on current word hits the sprite's box, remove a heart.		*/
#*			I do not know which signal works or not so I am keeping		*/
#*			both for now.												*/
func _on_area_2d_area_entered(area: Area2D) -> void:
	# Break out if the game is stopped
	if gameStopped: return
	if(lives == 3):
		$WrongSound.play()
		lives = lives - 1
		$Heart3.hide()
	elif(lives == 2):
		$WrongSound.play()
		lives = lives - 1
		$Heart2.hide()
	else:
		lives = lives - 1
		$WrongSound.play()
		$Heart1.hide()
#		this was causing bugs
#		await get_tree().create_timer(5).timeout
		_game_end()


#* Added:	Kenneth Ly Au												*/
#* Notes:	This is the collision box detection. If the box collision	*/
#*			on current word hits the sprite's box, remove a heart.		*/
#*			I do not know which signal works or not so I am keeping		*/
#*			both for now.												*/
func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if(lives == 3):
		lives = lives - 1
		$WordTyperSecret/Heart3.hide
	elif(lives == 2):
		lives = lives - 1
		$WordTyperSecret/Heart2.hide
	else:
		$WordTyperSecret/Heart1.hide
		await get_tree().create_timer(5).timeout
		_game_end()
