using Godot;
using System;

public partial class ReturnButton : Node
{
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}
	public void onReturnPressed()
	{
		GetTree().ChangeSceneToFile("res://main_menu.tscn");
		Console.Write("TESTING");
	}
}
