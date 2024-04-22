using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;

class Program
{
    static void Main(string[] args)
    {
        // Read sentences from file
        string[] sentences = ReadSentencesFromFile("sentences.txt");

        if (sentences == null)
        {
            Console.WriteLine("Error reading sentences from file.");
            return;
        }

        bool continuePlaying = true;

        // Main game loop
        while (continuePlaying)
        {
            // Play one round of the game
            PlayGame(sentences);

            // Ask the user if they want to continue playing
            continuePlaying = AskToContinue();
        }
    }

    static void PlayGame(string[] sentences)
    {
        const int numSentences = 3; // Number of sentences to display per round
        const int maxAttempts = 3; // Maximum number of attempts per sentence

        // Shuffle sentences for randomness
        sentences = ShuffleSentences(sentences);

        int correctCount = 0;
        int incorrectCount = 0;

        Console.WriteLine("Welcome to the Sentence Display Game!");
        Console.WriteLine($"You will be shown {numSentences} sentences randomly.");
        Console.WriteLine("Press Enter to start...");
        Console.ReadLine();

        // Loop through each sentence
        for (int i = 0; i < numSentences; i++)
        {
            string sentence = sentences[i];
            int attempts = 0;

            Console.WriteLine($"\nSentence {i + 1}: {sentence}");
            Console.WriteLine("Type the sentence:");

            // Attempt to type the correct sentence
            while (attempts < maxAttempts)
            {
                int attemptsLeft = maxAttempts - attempts; // Calculate attempts left
                Console.WriteLine($"Attempts left: {attemptsLeft}");

                string userTypedSentence = Console.ReadLine();

                // Check for empty input
                if (string.IsNullOrWhiteSpace(userTypedSentence))
                {
                    Console.WriteLine("You didn't type anything. Please try again.");
                    Console.WriteLine($"{sentence}");
                    continue;
                }

                // Check if typed sentence matches actual sentence
                if (CheckSentenceCorrectness(userTypedSentence, sentence))
                {
                    Console.WriteLine("\nSentence Correct!");
                    Console.WriteLine("Well Done!");
                    correctCount++;
                    break;
                }
                else
                {
                    Console.WriteLine("\nSentence Incorrect!");
                    Console.WriteLine($"{sentence}");
                    incorrectCount++;
                    attempts++;
                }
            }

            // If max attempts reached, increment incorrect count
            //Looks wierd but makes it so the incorrect count does not go over the max number of sentences.
            if (attempts == maxAttempts)
            {
                incorrectCount--;
                incorrectCount--;
            }
            else if (attempts == 2)
            {
                incorrectCount-- ;
            }
        }

        // Display game over message
        Console.WriteLine("\nGame Over!");
        Console.WriteLine($"You got {correctCount} correct and {incorrectCount} incorrect.");

        if (correctCount > incorrectCount)
        {
            Console.WriteLine("Purrfect! Keep up the good work!");
        }
        else if (incorrectCount > correctCount)
        {
            Console.WriteLine("Looks like your paws got crossed. Keep practicing and you will be pawsome.");
        }
        else
        {
            Console.WriteLine("You were off by a whisker. Keep at it you are almost there.");
        }
    }

    static string[] ReadSentencesFromFile(string filePath)
    {
        try
        {
            return File.ReadAllLines(filePath);
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Error reading file: {ex.Message}");
            return null;
        }
    }

    static string[] ShuffleSentences(string[] sentences)
    {
        Random random = new Random();
        return sentences.OrderBy(x => random.Next()).ToArray();
    }

    static bool CheckSentenceCorrectness(string typedSentence, string actualSentence)
    {
        typedSentence = NormalizeSentence(typedSentence);
        actualSentence = NormalizeSentence(actualSentence);

        return typedSentence == actualSentence;
    }

    static string NormalizeSentence(string sentence)
    {
        return new string(sentence.Where(c => !char.IsPunctuation(c)).ToArray()).ToLower();
    }

    static bool AskToContinue()
    {
        Console.WriteLine("Would you like to continue? (yes/no)");
        string input = Console.ReadLine().ToLower();

        while (input != "yes" && input != "no")
        {
            Console.WriteLine("Invalid response. Please type 'yes' or 'no'.");
            input = Console.ReadLine().ToLower();
        }

        return input == "yes";
    }
}
