using System;
using System.Linq;

class Program
{
    static string[] nouns = { "apple", "banana", "orange", "grape", "pineapple", "strawberry", "blueberry", "kiwi", "watermelon", "peach" };
    static string[] adjectives = { "red", "juicy", "sweet", "tasty", "fresh", "ripe", "delicious", "tangy", "fragrant", "colorful" };

    static string GenerateSentence()
    {
        Random random = new Random();
        string noun = nouns[random.Next(nouns.Length)];
        string adjective = adjectives[random.Next(adjectives.Length)];
        return $"The {adjective} {noun} is on the table.";
    }

    static void PlayGame(int numSentences)
    {
        int correctCount = 0;
        int incorrectCount = 0;

        Console.WriteLine("Welcome to the Sentence Typing Game!");
        Console.WriteLine($"You will be shown {numSentences} sentences, and you have to type each one as fast as you can.");
        Console.WriteLine("Ready? Let's get started!");
        Console.WriteLine("Press Enter to start...");
        Console.ReadLine();

        for (int i = 0; i < numSentences; i++)
        {
            string sentence = GenerateSentence();
            Console.WriteLine($"\nSentence {i + 1}: {sentence}");

            Console.WriteLine("Type the sentence:");
            string userTypedSentence = Console.ReadLine();

            string[] wordsInSentence = sentence.Split(' ');
            string[] wordsTypedByUser = userTypedSentence.Split(' ');

            bool isCorrect = true;
            for (int j = 0; j < wordsInSentence.Length; j++)
            {
                if (j < wordsTypedByUser.Length && wordsInSentence[j].ToLower() == wordsTypedByUser[j].ToLower())
                {
                    Console.Write(wordsTypedByUser[j] + " ");
                }
                else
                {
                    Console.Write($"[{wordsInSentence[j]}] ");
                    isCorrect = false;
                }
            }

            Console.WriteLine();
            if (isCorrect)
            {
                Console.WriteLine("Correct!");
                correctCount++;
            }
            else
            {
                Console.WriteLine("Incorrect!");
                incorrectCount++;
            }
        }

        Console.WriteLine("\nGame Over!");
        Console.WriteLine($"You got {correctCount} correct and {incorrectCount} incorrect.");
    }

    static void Main(string[] args)
    {
        int numSentences = 3; // Change this to the number of sentences you want to generate
        PlayGame(numSentences);
    }
}