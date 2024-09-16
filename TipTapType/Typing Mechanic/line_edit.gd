extends LineEdit
signal word_submitted(word: String)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func _correct():
	text = ""
	
func _wrong():
		editable = false
		await get_tree().create_timer(1.0).timeout
		editable = true
		text = ""

func _on_text_submitted(new_text):
	word_submitted.emit(new_text)
	pass # Replace with function body.
