using Godot;
using System;

public partial class WordInput : Control
{
	[Signal]
	public delegate void SubmitWordEventHandler(string wordSubmitted);
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public void OnTextSubmitted(string newText)
	{
		EmitSignal(SignalName.SubmitWord, newText);
		var lineInput = GetNode<LineEdit>("LineEdit");
		lineInput.Text = "";
	}
}
