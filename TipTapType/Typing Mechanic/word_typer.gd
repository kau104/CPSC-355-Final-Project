extends Node2D
var wordList = ["word1", "word2", "word3", "word4"]
var current_word: String
var upcoming_word: String
var correct_words = 0
signal correct_word_submitted

# Called when the node enters the scene tree for the first time.
func _ready():
	current_word = wordList.pick_random()
	$CurrentWord.text = current_word
	upcoming_word = wordList.pick_random()
	$UpcomingWord.text = upcoming_word
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func _on_line_edit_word_submitted(enterred_word):
	if enterred_word == current_word:
		correct_words += 1
		$CorrectWords.text = str(correct_words)
		current_word = upcoming_word
		$CurrentWord.text = upcoming_word
		upcoming_word = wordList.pick_random()
		$UpcomingWord.text = upcoming_word
		$LineEdit._correct()
	else:
		$TypingDisplay._on_word_typer_wrong_word_submitted(current_word, enterred_word)
		$LineEdit._wrong()
	pass # Replace with function body.
