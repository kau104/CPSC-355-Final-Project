extends CanvasLayer

# Use the data from the global script
func _ready():
	var correct_words = StatsController.correct_words
	var characters_typed = StatsController.characters_typed
	var characters_typed_succesfully = StatsController.characters_typed_succesfully
	
	$StatsLabel.text = "Correct Words: testing"
