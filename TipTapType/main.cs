using Godot;
using System;
using System.Runtime.CompilerServices;

public partial class main : Node
{


	[Export]
	public PackedScene WordObjectScene {get; set;}
	private int _score;

	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		var timer = GetNode<Timer>("WordSpawnTimer");
		timer.Start();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	private void OnWordSpawnTimerTimeout()
	{
		var random = new Random(); 
		WordObject word = WordObjectScene.Instantiate<WordObject>();
		var screenSizeX = GetViewport().GetVisibleRect().Size.X;
		var screenSizeY = GetViewport().GetVisibleRect().Size.Y;
		word.Position = new Vector2(random.Next(150, (int)screenSizeX-150), random.Next(100, (int)screenSizeY-100));

		AddChild(word);
	}

	public void OnWordSubmitted(string word)
	{
		GetTree().CallGroup("WordObjects", "CheckWord", word);
	}


	private void _on_quit_pressed()
	{
			GetTree().Quit();
	}
}


