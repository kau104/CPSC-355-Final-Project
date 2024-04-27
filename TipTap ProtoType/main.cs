using Godot;
using System;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Threading.Tasks;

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

		word.AddToGroup("NonActiveWords");
		AddChild(word);
		
		highlightNewWord();
	}

	public async void OnWordSubmitted(string word)
	{
		GetTree().CallGroup("HighlightedWord", "CheckWord", word);
		await ToSignal(GetTree().CreateTimer(0.05), "timeout");
		highlightNewWord();
	}

	private void highlightNewWord()
	{
		var allWords = GetTree().GetNodesInGroup("NonActiveWords");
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
		//mostRecentWord.RemoveFromGroup("NonActiveWords");
		mostRecentWord.AddToGroup("HighlightedWord");
		GetTree().CallGroup("HighlightedWord", "highlightWord");
	}

}
