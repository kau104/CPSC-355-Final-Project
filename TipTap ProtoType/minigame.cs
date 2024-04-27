using Godot;
using System;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Threading.Tasks;

public partial class minigame : Node
{
	[Export]
	//public PackedScene WordObjectScene {get; set;}
	public PackedScene WordObjectScene = GD.Load<PackedScene>("res://word_object.tscn");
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

	private async void OnWordSpawnTimerTimeout()
	{
		//Doesn't make a word if there are 10 or more words on screen already.
		if (GetTree().GetNodesInGroup("AllWords").Count >= 10) return;

		//Instances a new WordObject and adds it to the scene.
		var random = new Random(); 
		WordObject word = WordObjectScene.Instantiate<WordObject>();
		word.AddToGroup("AllWords");
		AddChild(word);

		//Gets window resolution variables
		var screenSizeX = GetViewport().GetVisibleRect().Size.X;
		var screenSizeY = GetViewport().GetVisibleRect().Size.Y;

		//Randomises word position, and moves it if it is overlapping with another word.
		word.Position = new Vector2(random.Next(50, (int)screenSizeX-200), random.Next(50, (int)screenSizeY-150));
		await ToSignal(GetTree().CreateTimer(0.1), "timeout");
		while (word.IsColliding()) 
		{
			word.Position = new Vector2(random.Next(50, (int)screenSizeX-200), random.Next(50, (int)screenSizeY-150));
			await ToSignal(GetTree().CreateTimer(0.1), "timeout");
			//GD.Print("moved");
		}

		//Makes word visible once it's position is finalised.
		word.Visible = true;
		
		//Highlights a new word if there is no word highlighted yet.
		if (GetTree().GetNodesInGroup("HighlightedWord").Count == 0) HighlightNewWord();
	}

	public async void OnWordSubmitted(string word)
	{
		GetTree().CallGroup("HighlightedWord", "CheckWord", word);
		await ToSignal(GetTree().CreateTimer(0.05), "timeout");
		if (GetTree().GetNodesInGroup("AllWords").Count != 0) HighlightNewWord();
	}

	private void HighlightNewWord()
	{
		var allWords = GetTree().GetNodesInGroup("AllWords");

		double mostRecent = 0;
		var mostRecentWord = allWords[0];
		foreach (WordObject aWord in allWords)
		{
			if (aWord.GetTimeOnScreen() < mostRecent)
			{
				mostRecentWord = aWord;
				mostRecent = aWord.GetTimeOnScreen();
			}
		}
		mostRecentWord.AddToGroup("HighlightedWord");
		GetTree().CallGroup("HighlightedWord", "highlightWord");
	}

	private void OnReturnPresed()
	{
		GetTree().ChangeSceneToFile("res://level_select.tscn");
	}

}
