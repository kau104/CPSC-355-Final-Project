using Godot;
using System;

public partial class crossroads : Sprite2D
{
	private void _on_crossroads_pressed()
	{
		GetTree().ChangeSceneToFile("res://main.tscn");
		Console.Write("TESTING");
	}

}


