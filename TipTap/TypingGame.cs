using Godot;
using System;
using System.Runtime.CompilerServices;

public partial class TypingGame : Control
{
    // Input and displayed words
    private Label wordLabel;
    private LineEdit playerInput;
    private Random random = new Random();
    
    //Counters
    private int correctCount = 0;
    private Label numcorrect;
    private int incorrectCount = 0;
    private Label numincorrect;

    private int attempts = 3;
    private Label triesleft;
    private int maxAttempts = 0;

    // End game 
    private int numwordsleft = 6; // can be changed
    private Label wordsremaining;
    private Label endbanner;
   
    


    private string[] wordList = { "don't","he", "of", "would", "if", "to", "was", "his", "very", "long", "and",
        "that", "had", "your", "about", "a", "she", "him", "its", "got", "I",
        "on", "her", "around", "six", "you", "they", "some", "never",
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
   
    public override void _Ready()
    {
       
         // Get references to the Label and LineEdit nodes
        wordLabel = GetNode<Label>("WordLabel");
        playerInput = GetNode<LineEdit>("PlayerInput");
        numcorrect = GetNode<Label>("NumCorrect");
        numincorrect = GetNode<Label>("NumIncorrect");
        endbanner = GetNode<Label>("EndBanner");
        wordsremaining = GetNode<Label>("NumWordsLeft");
        triesleft = GetNode<Label>("NumTriesLeft");
       
        // Start the game by displaying the first word
        StartNewWord();
    }

    private void StartNewWord()
    {
        // Choose a random word from the wordList array
        string word = wordList[random.Next(0, wordList.Length)];
        wordLabel.Text = word;
    }

    private void CheckInput(string input)
    {
            // Compare the player's input with the displayed word
            if (input.Equals(wordLabel.Text, StringComparison.OrdinalIgnoreCase))
            {
                if (wordLabel.Text.Contains("'"))
                {
                    if (input.Contains("'"))
                    {
                         // Correct word typed, start a new word
                        StartNewWord();
                        playerInput.Clear(); // Clear the input field for the next word
                        correctWord();
                        wordsRemaining();
                    }
                    else
                    {
                       // incorrectWord();
                        attemptsRemaining();
                    }
                }
                else
                {
                    // Correct word typed, start a new word
                    StartNewWord();
                    playerInput.Clear(); // Clear the input field for the next word
                    correctWord();
                    wordsRemaining();
                }
            }
            else if (input.Equals(""))
            {
                // to ensure you cannot just hit enter
            }
            else
            {
                playerInput.Clear();
               // incorrectWord();
                attemptsRemaining();
            }
         
    }

    private void wordsRemaining()
    {
        numwordsleft --;
        wordsremaining.Text = ": " + numwordsleft.ToString();
       
        if (numwordsleft == 0)
        {
            EndGame();
        }
        
    }
    
    private void attemptsRemaining()
    {
        attempts --;
        triesleft.Text = ": " + attempts.ToString();
        if (attempts == 2)
        {
            incorrectWord();
        }
        if (attempts == maxAttempts)
        {
            StartNewWord();
            wordsRemaining();
            attempts = 3;
            triesleft.Text = ": " + attempts.ToString();
        }
    }

    private void EndGame()
    {
        wordLabel.Text = "";
        playerInput.Editable = false;
        playerInput.Clear();
        
        if (correctCount > incorrectCount)
        {
           
         endbanner.Text = "Purrfect!";
           
        }
        else if (correctCount == incorrectCount)
        {
            endbanner.Text = "Off By a Whisker";
            
        }
        else
        {
            endbanner.Text = "Try Again";
            
        }
    }

    private void OnQuitButtonPressed()
    {
        GetTree().Quit();
    }

    private void OnResetPressed()
    {
        playerInput.Editable = true;
        endbanner.Text = "";
        correctCount = 0;
        numcorrect.Text = ": " + correctCount.ToString();
        incorrectCount = 0;
        numincorrect.Text = ": " + incorrectCount.ToString();
        attempts = 3;
        triesleft.Text = ": " + attempts.ToString();
        numwordsleft = 6;
        wordsremaining.Text = ": " + numwordsleft.ToString();
        StartNewWord();
        
    }

    private void correctWord()
    {
        correctCount++;
        
        numcorrect.Text = ": " + correctCount.ToString();
    }

    private void incorrectWord()
    {
        incorrectCount++;

        numincorrect.Text = ": " + incorrectCount.ToString();
    }

    // Called when the player types in the input field
    private void OnPlayerInputTextChanged(string newText)
    {
        // Check the player's input
        CheckInput(newText);
    }
}
