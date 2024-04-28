using Godot;
using System;
using System.Threading.Tasks;

public partial class main_menu : MarginContainer
{
	private AudioStreamPlayer2D audioPlayer;
	private AudioStreamPlayer2D backgroundMusic;
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		audioPlayer = GetNode<AudioStreamPlayer2D>("AudioStreamPlayer2D");
		backgroundMusic = GetNode<AudioStreamPlayer2D>("BackgroundMenu");
		backgroundMusic.Play();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public async void OnNewGamePressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().ChangeSceneToFile("res://crossraods.tscn");
		//Console.Write("TESTING");
	}

	public async void OnQuitPressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().Quit();
	}

	public async void OnSettingsPressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		//Console.Write("GoToSettings");
		GetTree().ChangeSceneToFile("res://settings.tscn");
	}
}
