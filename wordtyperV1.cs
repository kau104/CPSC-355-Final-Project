using System;
using System.Collections.Generic;
using System.Linq;

class WordTyper
{
    static List<string> words = new List<string> { "he", "of", "would", "if", "to", "was", "his", "very", "long", "and",
        "that", "had", "your", "about", "a", "she", "him", "its", "got", "I",
        "on", "her", "around", "six", "you", "they", "some", "don’t", "never",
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

    static Random random = new Random();
    static int minCorrectWordsToContinue = 3; // Minimum number of correct words required to continue
    static int wordsPerGame = 5; // Number of words per game

    static void Main(string[] args)
    {
        Console.WriteLine("Welcome to the Word Typer!");
        Console.WriteLine("Type the words shown on the screen correctly!");
        Console.WriteLine("Press Enter to start...");
        Console.ReadLine();

        while (true)
        {
            List<string> selectedWords = SelectWords(wordsPerGame);
            bool retry = true;

            while (retry)
            {
                Console.Clear();
                DisplayWords(selectedWords);

                Console.WriteLine("Type the words one by one and press Enter after each:");

                Dictionary<string, bool> correctnessDictionary = new Dictionary<string, bool>();
                foreach (var word in selectedWords)
                {
                    Console.Write($"{word}: ");
                    string inputWord = Console.ReadLine();

                    bool isCorrect = (inputWord.Equals(word, StringComparison.OrdinalIgnoreCase));
                    correctnessDictionary[word] = isCorrect;

                    for (int i = 0; i < Math.Min(inputWord.Length, word.Length); i++)
                    {
                        if (inputWord[i] == word[i])
                        {
                            Console.ForegroundColor = ConsoleColor.Green;
                            Console.Write(inputWord[i]);
                        }
                        else
                        {
                            Console.ForegroundColor = ConsoleColor.Red;
                            Console.Write(inputWord[i]);
                        }
                    }
                    Console.ResetColor();
                    Console.WriteLine();
                }

                // Check overall correctness
                int correctCount = correctnessDictionary.Values.Count(x => x);
                Console.WriteLine($"You typed {correctCount} out of {selectedWords.Count} words correctly.");

                // Ask to retry or continue
                if (correctCount < minCorrectWordsToContinue)
                {
                    Console.WriteLine($"You typed less than {minCorrectWordsToContinue} words correctly. Would you like to retry? (yes/no)");
                    string userInput = GetValidResponse("yes", "no");
                    if (userInput != "yes")
                    {
                        retry = false;
                        if (userInput == "no")
                        {
                            return;
                        }
                    }
                }
                else
                {
                    Console.WriteLine("You typed enough correct words to continue. Would you like to continue? (yes/no)");
                    string userInput = GetValidResponse("yes", "no");
                    if (userInput != "yes")
                    {
                        return;
                    }
                    else
                    {
                        selectedWords = SelectWords(wordsPerGame); // Select new words for the next round
                    }
                }
            }
        }
    }

    static List<string> SelectWords(int count)
    {
        List<string> selectedWords = new List<string>();
        for (int i = 0; i < count; i++)
        {
            int index = random.Next(words.Count);
            selectedWords.Add(words[index]);
        }
        return selectedWords;
    }

    static void DisplayWords(List<string> selectedWords)
    {
        foreach (var word in selectedWords)
        {
            Console.WriteLine(word);
        }
    }

    static string GetValidResponse(string option1, string option2)
    {
        string userInput;
        while (true)
        {
            userInput = Console.ReadLine().ToLower();
            if (userInput == option1 || userInput == option2)
            {
                break;
            }
            else
            {
                Console.WriteLine($"Invalid input. Please enter '{option1}' or '{option2}'.");
            }
        }
        return userInput;
    }
}
