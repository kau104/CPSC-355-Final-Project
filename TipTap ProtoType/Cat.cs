using Godot;
using System;

public partial class Cat : AnimatedSprite2D
{
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		Play(default);
	}
private void _on_mainmenubutton_pressed()
{
		GetTree().ChangeSceneToFile("res://main_menu.tscn");
}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}
}



