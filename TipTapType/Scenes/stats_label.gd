extends Label

func _ready():
	var correct_words = StatsController.correct_words
	var characters_typed = StatsController.characters_typed
	var characters_typed_succesfully = StatsController.characters_typed_succesfully
	print(correct_words)
	self.text = ("Stats:\n"
	+	"Correct Words: " + str(correct_words) + "\n"
	+ "Total Letters:" + str(characters_typed)
	)
