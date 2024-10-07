using Godot;
using System;
using System.Threading.Tasks;

public partial class crossroads : Sprite2D
{
	private AudioStreamPlayer2D audioPlayer;
	
	public override void _Ready()
	{
		audioPlayer = GetNode<AudioStreamPlayer2D>("AudioStreamPlayer2D");
	}
	
	private async void _on_crossroads_pressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().ChangeSceneToFile("res://minigame.tscn");
	}
	
	private async void _on_texture_button_pressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().ChangeSceneToFile("res://main_menu.tscn");
	}

	private async void _on_coming_soon_pressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		var musicController = GetNode("/root/MusicController"); // Access the autoloaded singleton by its path
		musicController.Call("play_candyMusic");
		GetTree().ChangeSceneToFile("res://Scenes/CandyLandWorld.tscn");
	}

	private async void _on_coming_soon_2_pressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		var musicController = GetNode("/root/MusicController"); // Access the autoloaded singleton by its path
		musicController.Call("play_candyMusic");
		GetTree().ChangeSceneToFile("res://Scenes/ForestWorld.tscn");
	}



	private async void _on_button_pressed()
	{
		audioPlayer.Play();
		await Task.Delay(250);
		GetTree().ChangeSceneToFile("res://TutorialLevel1.tscn");
	}
}
