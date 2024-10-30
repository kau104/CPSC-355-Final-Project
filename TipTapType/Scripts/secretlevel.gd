extends Node2D

var passWord = "HelloWorld"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var passWord = "HelloWorld"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_line_edit_text_submitted(new_text: String) -> void:
	if(new_text == passWord):
		get_tree().change_scene_to_file("res://crossroads.tscn")


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.
