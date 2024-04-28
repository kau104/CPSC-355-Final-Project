using Godot;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;

public partial class WordObject : Area2D
{
        [Export]
        public double timeOnScreen = 0;
        public Label textbox;
        private CollisionShape2D collision;
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
                Visible = false;
                textbox = GetNode<Label>("WordText");
                collision = GetNode<CollisionShape2D>("WordCollisionShape");

		int index = (int)(GD.Randi() % wordList.Count);
		textbox.Text = wordList[index];

                UpdateCollision();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
                timeOnScreen += delta;
	}

        public void OnMouseEntered()
        {
                GD.Print("TEST");
        }

	public void CheckWord(string word)
	{
		if (textbox.Text == word) QueueFree();
	}

        public double GetTimeOnScreen()
        {
                return timeOnScreen;
        }

        public void highlightWord()
        {
                var new_sb = new StyleBoxFlat();
                new_sb.BgColor = Color.Color8(90,90,190,180);
                textbox.AddThemeStyleboxOverride("normal", new_sb);
        }

        public bool IsColliding()
        {
                return GetOverlappingAreas().Count != 0;
        }

        public void UpdateCollision()
        {
                string word = textbox.Text;
                Vector2 textSize = textbox.GetThemeFont("font").GetStringSize(word, HorizontalAlignment.Left, -1, 64);
                var rect = new RectangleShape2D();
                rect.Size = textSize;

                collision.Shape = rect;
                collision.Position = new Vector2(textSize.X/2, textSize.Y/2);
        }

	private List<string> wordList = new List<string>() 
        {"he", "of", "would", "if", "to", "was", "his", "very", "long", "and",
        "that", "had", "your", "about", "a", "she", "him", "its", "got", "I",
        "on", "her", "around", "six", "you", "they", "some", "don't", "never",
        "it", "but", "as", "right", "seven", "in", "at", "then", "green", "eight",
        "said", "with", "could", "their", "today", "for", "all", "when", "call",
        "myself", "up", "there", "were", "sleep", "much", "look", "out", "them",
        "five", "keep", "is", "be", "ask", "wash", "try", "go", "have", "an",
        "or", "start", "we", "am", "over", "before", "ten", "little", "do", "just",
        "been", "bring", "down", "did", "from", "off", "drink", "can", "what", "any",
        "cold", "only", "see", "so", "how", "tell", "better", "not", "get", "know",
        "work", "hold", "one", "like", "put", "first", "warm", "my", "this", "take",
        "does", "full", "me", "will", "every", "goes", "done", "big", "yes", "old",
        "write", "light", "come", "went", "by", "always", "pick", "blue", "are",
        "after", "made", "hurt", "red", "now", "think", "gave", "cut", "where",
        "no", "let", "us", "kind", "jump", "came", "going", "buy", "fall", "away",
        "ride", "walk", "those", "carry", "here", "into", "again", "use", "small",
        "help", "good", "may", "fast", "own", "make", "want", "stop", "pull",
        "show", "yellow", "too", "fly", "both", "hot", "two", "pretty", "round",
        "sit", "far", "play", "four", "give", "which", "draw", "run", "saw", "once",
        "read", "clean", "find", "well", "open", "why", "grow", "three", "ran",
        "has", "found", "together", "funny", "brown", "live", "because", "shall",
        "thank", "laugh", "eat", "who", "new", "must", "black", "white", "soon",
        "our", "ate", "say", "under", "please", "best", "upon", "these", "sing",
        "wish", "many" };

}
