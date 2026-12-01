import 'dart:math';
import 'clues.dart';

class Game {
  int secretNumber = Random().nextInt(50) + 1;
  int guessesLeft = 7;
  int cluesLeft = 2;
  String feedback = '';
  bool isGuessed = false;
  List<String> clues = [];

  Game() {
    clues = generateClues(secretNumber);
  }


  void checkGuess(int guess) {

    if (isGuessed || guessesLeft == 0) {
      return;
    }

    if (guess < 1 || guess > 50) {
      feedback = 'Enter a number between 1 and 50.';
      return;
    }

    guessesLeft--;

    if (guess == secretNumber) {
      feedback = 'Correct!';
      isGuessed = true;
    } else if (guess > secretNumber) {
      feedback = 'Too high! Try again.';
    } else {
      feedback = 'Too low! Try again.';
    }

    if (guessesLeft == 0 && !isGuessed) {
      feedback = 'Game over! The number was $secretNumber.';
    }

  }

  String getClue() {
    if (cluesLeft == 0 || isGuessed || guessesLeft == 0) {
      return '';
    }

    int index = Random().nextInt(clues.length);
    String clue = clues[index];

    clues.removeAt(index);
    cluesLeft--;

    return clue;
  }

  void newGame() {
    secretNumber = Random().nextInt(50) + 1;
    clues = generateClues(secretNumber);
    guessesLeft = 7;
    cluesLeft = 2;
    feedback = '';
    isGuessed = false;
  }















}
