extends RichTextLabel


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_word_typer_wrong_word_submitted(current_word, enterred_word):
	var i = 0
	var cor_letters = 0
	var letters = 0
	var new_word = ""
	for a in current_word:
		i += 1
		if i > enterred_word.length():
			letters += 1
			new_word += ("[color=blue]" + a + "[/color]")
		elif enterred_word[i-1] != a:
			letters += 1
			new_word += ("[color=red]" + enterred_word[i-1] + "[/color]")
		else:
			letters += 1
			cor_letters += 1
			new_word += ("[color=green]" + enterred_word[i-1] + "[/color]")
	parse_bbcode(new_word)
	print([letters, cor_letters])
	return [letters, cor_letters]


func _on_word_typer_text_changed(new_text):
	text = new_text
