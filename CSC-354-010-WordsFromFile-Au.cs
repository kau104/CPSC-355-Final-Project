using System;
using System.IO;
using System.Collections.Generic;
class Program{
    static List<string> words = new List<string>();
    static void Main(string[] args){
        ReadFromFile();
        playGame();
    }
    
    static void ReadFromFile(){
        string testFile = @"C:\Users\raiji\OneDrive\Desktop\Kutztown Classes\CSC 354 010\ConsoleApp1\test.txt";
        using (StreamReader reader = new StreamReader(testFile)){
            string sentenceFromLine;
            while ((sentenceFromLine = reader.ReadLine()) != null){
                words.Add(sentenceFromLine);
            }
        }
    }
    static bool compareUserToWord(Random rnd ){
        int rndNum = rnd.Next(0, words.Count);
        Console.WriteLine("Your sentence is: " + words[rndNum]);
        Console.Write("Input: ");
        String userInput = Console.ReadLine();
        if(userInput.Equals(words[rndNum])){
            return true;
        }
        else{
            return false;
        }
    }
    static void playGame(){
        int wrongCounter = 5;
        while(wrongCounter != 0){
            Random rnd = new Random(); // Declare Random outside of the method
            if(compareUserToWord(rnd) == false){
                wrongCounter--;
                Console.WriteLine("Wrong");
                Console.WriteLine("You have " + wrongCounter + " lives left.");
            }
            else{
                Console.WriteLine("Correct");
            }            
        }
    }
}
