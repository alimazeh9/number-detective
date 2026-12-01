import 'package:flutter/material.dart';
import 'game.dart';
import 'page2.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  Game game = Game();
  TextEditingController guessController = TextEditingController();
  String clueText = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text(
          '🔎 NUMBER DETECTIVE',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 300,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                'Guess a number from 1 to 50',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 140,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text('Guesses left'),
                      Text('${game.guessesLeft}', style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      )),
                    ],
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  width: 140,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text('Clues left'),
                      Text('${game.cluesLeft}', style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      )),
                    ],
                  ),
                ),
              ],
            ),SizedBox(height: 20),
            SizedBox(
              width: 300,
              child: TextField(
                controller: guessController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter your guess',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
                minimumSize: Size(300, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                int? guess = int.tryParse(guessController.text);

                setState(() {
                  if (guess == null) {
                    game.feedback = 'Please enter a valid number.';
                  } else {
                    game.checkGuess(guess);
                  }
                });
              },
              child: Text('Submit Guess'),
            ),SizedBox(height: 15),
            Text(
              game.feedback,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
              ),
            ),SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade100,
                foregroundColor: Colors.blue.shade900,
                minimumSize: Size(300, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                setState(() {
                  String clue = game.getClue();

                  if (clue.isNotEmpty) {
                    clueText = clue;
                  }
                });
              },
              child: Text('Get Random Clue'),
            ),SizedBox(height: 10),
            Text(
              clueText,
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue.shade900,
              ),
            ),if (game.isGuessed)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Page2(
                        secretNumber: game.secretNumber,
                      ),
                    ),
                  );setState(() {
                    game.newGame();
                    guessController.clear();
                    clueText = '';
                  });
                },
                child: Text('Unlock Mystery Challenge'),
              ),
            SizedBox(height: 15),
            TextButton(
              onPressed: () {
                setState(() {
                  clueText = '';
                  game.newGame();
                  guessController.clear();
                });
              },
              child: Text(
                'New Game',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}