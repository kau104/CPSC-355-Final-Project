using Godot;
using System;

public partial class MusicControllerC : Node
{
	private AudioStreamPlayer Music;
	private AudioStream menuMusic;
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		Music = GetNode<AudioStreamPlayer>("MusicControllerC");
		if(Music == null)
		{
			GD.PrintErr("Audio node not found");
			return;
		}
		menuMusic = GD.Load<AudioStream>("res://Sound/732088__gregorquendel__tchaikovsky-the-seasons-12-december-christmas.mp3");
		if (menuMusic == null)
		{
			GD.PrintErr("Failed to load audio stream.");
			return;
		}
		Music.Stream = menuMusic;
	}
	public void PlayMusic()
	{
		 if (Music != null && menuMusic != null)
		{
			Music.Play();
		}
		else
		{
			GD.PrintErr("Cannot play music because AudioStreamPlayer or AudioStream is null.");
		}
	}
	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}
}
