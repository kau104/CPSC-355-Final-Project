extends Control

@onready var label = $Label

@export var text_list: Array[String] = ['Hi! Welcome to my Kingdom! \nMy name is King Purrsworth.',
	"Let's teach you to type!", "The home row is asdfjkl;. Return your fingers here after typing other letters.",
	"Use your left pointer finger for r, t, f, g, v, and b",
	"Use your right pointer finger for y, u, h, j, n, and m"]  # List of sentences to display
@export var typing_speed: float = 0.05    # Time delay between characters
var current_index: int = 0                # Current sentence index
var is_typing: bool = false               # Tracks if typing animation is ongoing
var full_text: String = ""                # Full sentence being typed out
var displayed_text: String = ""           # Text currently shown on the Label

func _ready():
	update_text()  # Display the first sentence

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
		await get_tree().create_timer(typing_speed).timeout
	is_typing = false
	label.text = full_text  # Ensure full text is displayed at the end

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):  # Ensure you've defined this action in Input Map
		if is_typing:
			is_typing = false  # Skip typing animation
			label.text = full_text  # Show full text immediately
		else:
			current_index += 1
			update_text()


func _on_button_pressed() -> void:
	if is_typing:
		# If typing animation is ongoing, finish it and display the full text
		is_typing = false
		label.text = full_text
	else:
		# If typing is complete, move to the next sentence
		current_index += 1
		update_text()
