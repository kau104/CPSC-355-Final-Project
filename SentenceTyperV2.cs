using System;
using System.Collections.Generic;
using System.Linq;

class Program
{
    // Database of sentences
    static string[] sentences = {
        // Sentences...
        "He was very tired after playing for a long time.",
        "If she goes around the corner, she will find her toy.",
        "I would like to have some cookies for snack time.",
        "His dog got lost in the park yesterday.",
        "I am thinking about what to draw for art class.",
        "She had her birthday party at the park last week.",
        "Your backpack is on the table over there.",
        "They are going to have so much fun at the party today.",
        "Don’t forget to wash your hands before eating.",
        "I never go to bed without brushing my teeth.",
        "It is cold outside, so wear your warm jacket.",
        "But I want to play outside for a little longer.",
        "As soon as the bell rings, we can go home.",
        "Seven birds were flying in the sky.",
        "In the garden, there are many colorful flowers.",
        "The green apple is bigger than the red one.",
        "Eight ducks were swimming in the pond.",
        "She said hello to me with a big smile.",
        "Could you please pass me the crayons?",
        "Their cat sleeps under the table every afternoon.",
        "Today is a very special day because it's my birthday!",
        "When I grow up, I want to be a firefighter.",
        "My mom will call me when dinner is ready.",
        "I picked some flowers for my grandma in the garden.",
        "After school, I like to play with my friends at the park.",
        "We are going to have a picnic in the forest tomorrow.",
        "Can you help me find my missing sock, please?",
        "The cat always sits on the windowsill to watch the birds.",
        "Let's go to the beach and build a sandcastle together.",
        "She is very good at drawing pictures of animals.",
        "I like to read books about dinosaurs.",
        "My dad will drive me to soccer practice this afternoon.",
        "The sun is shining, so it's a perfect day for a bike ride.",
        "They are going to bake cookies for the school bake sale.",
        "Can you show me how to tie my shoelaces?",
        "I wish I could fly like a bird in the sky.",
        "The teacher gave us a puzzle to solve in class today.",
        "It's important to always say please and thank you.",
        "The little puppy likes to chase its tail in circles.",
        "We found a treasure map and decided to go on an adventure."
    };

    // Main function
    static void Main(string[] args)
    {
        bool continuePlaying = true;

        // Main game loop
        while (continuePlaying)
        {
            
            PlayGame();

            
            continuePlaying = AskToContinue();
        }
    }

    // Function to play one round of the game
    static void PlayGame()
    {
        const int numSentences = 3; // Number of sentences to display per round

        // Shuffle sentences for randomness
        sentences = ShuffleSentences(sentences);

        int correctCount = 0;
        int incorrectCount = 0;

        Console.WriteLine("Welcome to the Sentence Display Game!");
        Console.WriteLine($"You will be shown {numSentences} sentences randomly.");
        Console.WriteLine("Press Enter to start...");
        Console.ReadLine();

        // Display random sentences and check correctness
        for (int i = 0; i < numSentences; i++)
        {
            string sentence = sentences[i];

            Console.WriteLine($"\nSentence {i + 1}: {sentence}");
            Console.WriteLine("Type the sentence:");

            string userTypedSentence = Console.ReadLine();
            Tuple<bool[], string[]> result = CheckWordCorrectness(userTypedSentence, sentence);

            DisplayCorrectness(result);

            // Update correct and incorrect counts
            if (result.Item1.All(x => x))
            {
                Console.WriteLine("\nSentence Correct!");
                correctCount++;
            }
            else
            {
                Console.WriteLine("\nSentence Incorrect!");
                incorrectCount++;
            }
        }

        // Display game over message
        Console.WriteLine("\nGame Over!");
        Console.WriteLine($"You got {correctCount} correct and {incorrectCount} incorrect.");
    }

    // Function to shuffle sentences for randomness
    static string[] ShuffleSentences(string[] sentences)
    {
        Random random = new Random();
        return sentences.OrderBy(x => random.Next()).ToArray();
    }

    // Function to check correctness of typed words
    static Tuple<bool[], string[]> CheckWordCorrectness(string typedSentence, string actualSentence)
    {
        // Normalize both sentences
        typedSentence = NormalizeSentence(typedSentence);
        actualSentence = NormalizeSentence(actualSentence);

        // Split sentences into words
        string[] typedWords = typedSentence.Split(' ', StringSplitOptions.RemoveEmptyEntries);
        string[] actualWords = actualSentence.Split(' ', StringSplitOptions.RemoveEmptyEntries);

        // Compare typed words with actual words
        bool[] correctness = new bool[typedWords.Length];
        correctness = false;
        string[] words = new string[typedWords.Length];

        for (int i = 0; i < typedWords.Length; i++)
        {
            correctness[i] = typedWords[i] == actualWords[i];
            words[i] = typedWords[i];
        }

        return Tuple.Create(correctness, words);
    }

    // Function to normalize sentence
    static string NormalizeSentence(string sentence)
    {
        // Remove punctuation and convert to lowercase
        return new string(sentence.Where(c => !char.IsPunctuation(c)).ToArray()).ToLower();
    }

    // Function to display correctness of typed words
    static void DisplayCorrectness(Tuple<bool[], string[]> result)
    {
        Console.WriteLine("Correctness:");

        for (int j = 0; j < result.Item1.Length; j++)
        {
            Console.ForegroundColor = result.Item1[j] ? ConsoleColor.Green : ConsoleColor.Red;
            Console.Write($"{result.Item2[j]} ");
        }

        Console.ResetColor();
    }

    // Function to ask if the player wants to continue playing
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
