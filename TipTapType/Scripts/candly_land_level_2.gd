#************************************************************/
#* Author:          Anthony Alexi?                          */
#* Edited By:       Kenneth Ly Au                           */
#* Creation Date:   9/10/2024                               */
#* Course:          CSC355 010                              */
#* Professor:       Professor Demarco                       */
#* Assignment:      Capstone                                */
#* Purpose:         CandyLand Level 1                       */
#************************************************************/
extends Node

# Input and displayed words
var word_label
var player_input
var random = RandomNumberGenerator.new()

# Counters
var correct_count = 0
var numcorrect
var incorrect_count = 0
var numincorrect
var winCondition = 3
var attempts = 3
var triesleft
var max_attempts = 0

# End game
var numwordsleft = 6 # can be changed
var wordsremaining
var endbanner

# Edited by Kenneth Ly Au
# Change the original word list to simple candy words
var word_list = [
	"I don't like Cocoa.", "I love Milk Chocolate.", "Dark Chocolate is gross.", "Hershey Bars are great.", 
	"Please give me 5 Hershey's kisses.", "Wow you got me Reese's!", "My mom makes great Peanut Butter cookies.", 
	"Almonds are worse than chocolate.", "Caramel or strawberry?", "Crunch bars are way too good.", 
	"Syrup will go great!", "Hmm Grandma's Cookies!", "Whip Cream please!", "Double Chocolate Fudge.", 
	"S'mores need good crackers", "What are Minis?", "Twizzlers are okay.", "Where do you get Truffles?", 
	"Throw away the Wrapper.", "Sugary Sweetness.", "Kit Kats are the best", "1 Cookies & Cream please!",
	"Mint taste like toothpaste", "Hot Hot Hot Chocolate"
]

func _ready():
	# Get references to the Label and LineEdit nodes
	#word_label = $WordLabel
	word_label = get_node("MainContainer/WordLabel")
	player_input = get_node("MainContainer/PlayerInput")
	numcorrect =  get_node("MainContainer/NumCorrect")
	numincorrect = get_node("MainContainer/NumIncorrect")
	endbanner =  get_node("MainContainer/EndBanner")
	wordsremaining =  get_node("MainContainer/WordsLeft")
	triesleft =  get_node("MainContainer/TriesLeft")
	# Start the game by displaying the first word
	start_new_word()

func start_new_word():
	# Choose a random word from the word_list array
	var word = word_list[random.randi_range(0, word_list.size() - 1)]
	word_label.text = word
	print("start_new_word")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and not event.is_pressed():
		var typed_event = event as InputEventKey
		var key_typed = PackedByteArray([typed_event.unicode]).get_string_from_utf8()
		
func _on_player_input_text_submitted(text):
	print("_on_player_input_text_submitted")
	# Compare the player's input with the displayed word
	if text == word_label.text:
			# Correct word typed, start a new word
			start_new_word()
			player_input.clear() # Clear the input field for the next word
			correct_word()
			if correct_count == winCondition:
				$VictorySound.play()
				MusicController.pauseMusic()
				await get_tree().create_timer(3.1).timeout
				end_game()
				
	else:
		player_input.clear()
		incorrect_word()

# Edited by Kenneth Ly Au
# Added delays and exit condition
func end_game():
	endbanner.text = "Purrfect!"
	#await(get_tree().create_timer(0.5), "timeout")
	GlobalLock._unlockCandlyLandLevel2Lock()
	get_tree().change_scene_to_file("res://Scenes/CandyLandWorld.tscn")

func correct_word():
	correct_count += 1
	if(correct_count != winCondition):
		$CorrectSound.play()
	numcorrect.text = ": " + str(correct_count)

func incorrect_word():
	incorrect_count += 1
	$WrongSound.play()
	numincorrect.text = ": " + str(incorrect_count)
# Called when the player types in the input field
func _on_player_input_text_changed(new_text):
	# Check the player's input
	print("_on_player_input_text_changed")
	_on_player_input_text_submitted(new_text)

func _on_quit_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/CandyLandWorld.tscn")
