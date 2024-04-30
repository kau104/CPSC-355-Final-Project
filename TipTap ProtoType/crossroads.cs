using Godot;
using System;

public partial class crossroads : Sprite2D
{
	private void _on_crossroads_pressed()
	{
		GetTree().ChangeSceneToFile("res://minigame.tscn");
	}
	private void _on_texture_button_pressed()
	{
		GetTree().ChangeSceneToFile("res://main_menu.tscn");

	}

	private void _on_coming_soon_pressed()
	{
		GetTree().ChangeSceneToFile("res://cat_animation.tscn");
	}


	private void _on_button_pressed()
	{
		GetTree().ChangeSceneToFile("res://ScrollTyping.tscn");
	}


}

