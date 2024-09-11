using Godot;
using System;
using System.Threading.Tasks;

public partial class MainMenu : MarginContainer
{
	public override void _Ready(){
		//MusicController.playMusic();	
	}
	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public async void OnNewGamePressed()
	{
		GetTree().ChangeSceneToFile("res://crossroads.tscn");
	}

	public async void OnQuitPressed()
	{
		GetTree().Quit();
	}

	public async void OnSettingsPressed()
	{
		GetTree().ChangeSceneToFile("res://settings.tscn");
	}
}
