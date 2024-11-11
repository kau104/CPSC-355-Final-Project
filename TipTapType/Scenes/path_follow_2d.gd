extends PathFollow2D

var speed = .03
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_ratio += delta * speed
	if(progress_ratio >= 1.0):
		MusicController.play_music()
		get_tree().change_scene_to_file("res://Scenes/settings.tscn")
