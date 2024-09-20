using Godot;
using System;
using System.Threading.Tasks;

public partial class main_menu : MarginContainer
{
	private AudioStreamPlayer2D audioPlayer;
	public override void _Ready()
	{
		audioPlayer = GetNode<AudioStreamPlayer2D>("AudioStreamPlayer2D");
		var musicController = GetNode("/root/MusicController"); // Access the autoloaded singleton by its path
		musicController.Call("play_musicFirstTime");
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public async void OnNewGamePressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().ChangeSceneToFile("res://crossroads.tscn");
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
		GetTree().ChangeSceneToFile("res://Scenes/settings.tscn");
	}
}
