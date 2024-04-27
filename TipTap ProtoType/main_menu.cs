using Godot;
using System;

public partial class main_menu : MarginContainer
{
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public void OnNewGamePressed()
	{
		GetTree().ChangeSceneToFile("res://crossroads.tscn");
		Console.Write("TESTING");
	}

	public void OnQuitPressed()
	{
		GetTree().Quit();
	}
}
