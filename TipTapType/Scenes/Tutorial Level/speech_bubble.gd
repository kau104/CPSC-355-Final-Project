extends Control

@onready var label = $Label

@export var text_list: Array[String] = []  # List of sentences to display
var typing_speed: float = 0.05    # Time delay between characters
var current_index: int = 0                # Current sentence index
var is_typing: bool = false               # Tracks if typing animation is ongoing
var full_text: String = ""                # Full sentence being typed out
var displayed_text: String = ""           # Text currently shown on the Label
var new_list
var end_screen_instance = preload("res://Scenes/game_end_screen.tscn")

func _ready():
	update_text()  # Display the first sentence

# Setter for text_list
func set_text_list(new_list: Array[String]):
	text_list = new_list

func update_text():
	if current_index < text_list.size():
		full_text = text_list[current_index]
		displayed_text = ""
		is_typing = true
		$Label.text = ""
		type_text(full_text)
	else:
		queue_free()  # Remove the bubble when all text is displayed

func type_text(text: String):
	for char in text:
		if not is_typing:
			break
		displayed_text += char
		label.text = displayed_text
		if is_inside_tree():
			await get_tree().create_timer(typing_speed).timeout
	is_typing = false
	label.text = full_text  # Ensure full text is displayed at the end

func _on_next_button_pressed() -> void:
	if is_typing:
		# If typing animation is ongoing, finish it and display the full text
		is_typing = false
		label.text = full_text
	else:
		# If typing is complete, move to the next sentence
		current_index += 1
		update_text()


func _on_skip_button_pressed() -> void:
	current_index = text_list.size()
	update_text()
