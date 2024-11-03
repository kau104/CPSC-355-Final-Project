extends Node2D

var playSceneLoad = load("res://Typing Mechanic/word_typer.tscn")

func _ready():
	var playScene = playSceneLoad.instantiate()
	add_child(playScene)
func _on_exitbtn_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Forest/ForestWorld.tscn")
