import 'package:flutter/material.dart';
import 'trivia.dart';

class Page2 extends StatefulWidget {
  final int secretNumber;

  const Page2({super.key, required this.secretNumber});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  int? selectedIndex;
  bool isSubmitted = false;
  bool isCorrect = false;
  @override
  Widget build(BuildContext context) {
    Trivia trivia = triviaList[widget.secretNumber - 1];
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: Text(
          '🧩 Mystery Challenge',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 500,
            padding: EdgeInsets.all(25),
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
              trivia.question,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),SizedBox(height: 20),

        SizedBox(
          width: 500,
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              for (int i = 0; i < trivia.options.length; i++)
                SizedBox(
                  width: 230,
                  height: 65,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSubmitted && i == trivia.correctIndex
                          ? Colors.green.shade600
                          : isSubmitted && selectedIndex == i
                          ? Colors.red.shade600
                          : selectedIndex == i
                          ? Colors.blue.shade700
                          : Colors.blue.shade100,

                      foregroundColor: selectedIndex == i ||
                          (isSubmitted && i == trivia.correctIndex)
                          ? Colors.white
                          : Colors.blue.shade900,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      if (!isSubmitted) {
                        setState(() {
                          selectedIndex = i;
                        });
                      }
                    },
                    child: Text(
                      '${['A', 'B', 'C', 'D'][i]}. ${trivia.options[i]}',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
            ],
          ),
        ),SizedBox(height: 20),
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
              if (selectedIndex == null || isSubmitted) {
                return;
              }

              setState(() {
                isSubmitted = true;
                isCorrect = selectedIndex == trivia.correctIndex;
              });
            },
            child: Text('Submit Answer'),
          ),SizedBox(height: 15),
          if (isSubmitted)
            Text(
              isCorrect
                  ? 'Correct! You unlocked your mystery reward!'
                  : 'Wrong answer! Better luck next time.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isCorrect ? Colors.green : Colors.red,
              ),
            ),if (isSubmitted && isCorrect)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                minimumSize: Size(220, 45),
                elevation: 5,
                textStyle: TextStyle(
                  fontFamily: 'Comic Sans MS',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('Your Mystery Reward!'),
                      content: Image.asset(
                        'assets/images/${widget.secretNumber}.png',
                        width: 400,
                        height: 400,
                        fit: BoxFit.contain,
                      ),
                      actions: [
                        TextButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple.shade600,
                            foregroundColor: Colors.white,
                            textStyle: TextStyle(
                              fontFamily: 'Comic Sans MS',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                            elevation: 5,
                            minimumSize: Size(300, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('Close'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text('🎁 Claim Reward'),
            ),SizedBox(height: 20),
          if (isSubmitted)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Return to Game',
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