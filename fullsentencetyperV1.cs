using System;
using System.Collections.Generic;
using System.Linq;

class Program
{
    //will need to move to a separate database- likely to be a .txt file
    
    static string[] sentences = {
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

    //starts the program
    
    static void Main(string[] args)
    {
        bool continuePlaying = true;
        bool retry = false;
        List<string> retrySentences = new List<string>();

        while (continuePlaying)
        {
            int numSentences = 3; // Change this to the number of sentences you want to display
            int correctCount = 0;
            int incorrectCount = 0;

            Console.WriteLine("Welcome to the Sentence Display Game!");
            Console.WriteLine($"You will be shown {numSentences} sentences randomly.");
            Console.WriteLine("Press Enter to start...");
            Console.ReadLine();

            if (!retry)
            {
                // Creates random sentences
                
                Random random = new Random();
                sentences = sentences.OrderBy(x => random.Next()).ToArray();
                retrySentences.Clear();
                retrySentences.AddRange(sentences);
            }
            else
            {
                sentences = retrySentences.ToArray();
                retry = false;
            }

            // Display random sentences and check correctness
            for (int i = 0; i < numSentences; i++)
            {
                Console.WriteLine($"\nSentence {i + 1}: {sentences[i]}");
                Console.WriteLine("Type the sentence:");

                string userTypedSentence = Console.ReadLine();
                Tuple<bool[], string[]> result = CheckWordCorrectness(userTypedSentence, sentences[i]);

                Console.WriteLine("Correctness:");

                for (int j = 0; j < result.Item1.Length; j++)
                {
                    Console.ForegroundColor = result.Item1[j] ? ConsoleColor.Green : ConsoleColor.Red;
                    Console.Write($"{result.Item2[j]} ");
                }

                Console.ResetColor();

                // Update correct and incorrect counts based on word correctness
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

            Console.WriteLine("\nGame Over!");
            Console.WriteLine($"You got {correctCount} correct and {incorrectCount} incorrect.");

            if (correctCount >= 2)
            {
                string input = "";
                while (input != "yes" && input != "no")
                {
                    Console.WriteLine("Well done! Would you like to continue? (yes/no)");
                    input = Console.ReadLine().ToLower();

                    if (input != "yes" && input != "no")
                    {
                        Console.WriteLine("Invalid response. Please type 'yes' or 'no'.");
                    }
                }
                continuePlaying = input == "yes";
                if (!continuePlaying)
                {
                    break; // Exit the loop if the user doesn't want to continue
                }
            }
            else
            {
                string input = "";
                while (input != "yes" && input != "no")
                {
                    Console.WriteLine("You didn't reach the required number of correct sentences. Would you like to retry? (yes/no)");
                    input = Console.ReadLine().ToLower();

                    if (input != "yes" && input != "no")
                    {
                        Console.WriteLine("Invalid response. Please type 'yes' or 'no'.");
                    }
                }
                retry = input == "yes";
                if (!retry)
                {
                    break; // Exit the loop if the user doesn't want to retry
                }
            }
        }
    }

    static Tuple<bool[], string[]> CheckWordCorrectness(string typedSentence, string actualSentence)
    {
        // Normalize both sentences to ignore case and punctuation
        typedSentence = NormalizeSentence(typedSentence);
        actualSentence = NormalizeSentence(actualSentence);

        // Split sentences into words
        string[] typedWords = typedSentence.Split(' ', StringSplitOptions.RemoveEmptyEntries);
        string[] actualWords = actualSentence.Split(' ', StringSplitOptions.RemoveEmptyEntries);

        // Compare typed words with actual words
        bool[] correctness = new bool[typedWords.Length];
        string[] words = new string[typedWords.Length];

        for (int i = 0; i < typedWords.Length; i++)
        {
            correctness[i] = typedWords[i] == actualWords[i];
            words[i] = typedWords[i];
        }

        return Tuple.Create(correctness, words);
    }

    static string NormalizeSentence(string sentence)
    {
        // Remove punctuation and convert to lowercase
        string normalizedSentence = new string(sentence.Where(c => !char.IsPunctuation(c)).ToArray());
        return normalizedSentence.ToLower();
    }
}
