import 'package:chap3/config/question_config.dart';
import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  const Result(this.questions, this.storeAnswer, {super.key});

  final List<String> storeAnswer;
  final List<Questions> questions;

  int getCorrectCount() {
    int correctCount = 0;
    for (int i = 0; i < questions.length; i++) {
      if (storeAnswer[i] == questions[i].correctAnswer) {
        correctCount++;
      }
    }
    return correctCount;
  }

  int getScorePercentage() {
    if (questions.isEmpty) return 0;
    return ((getCorrectCount() / questions.length) * 100).toInt();
  }

  String percentageMessage() {
    int percentage = getScorePercentage();
    if (percentage == 100) {
      return 'You got an excellent job! ';
    } else if (percentage >= 80) {
      return 'Good job! ';
    } else if (percentage >= 60) {
      return 'Not bad! Keep practicing ';
    } else {
      return 'Keep up, you will get better! ';
    }
  }

  @override
  Widget build(BuildContext context) {
    int correctCount = getCorrectCount();
    int percentage = getScorePercentage();
    int totalQuestions = questions.length;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Quiz Result",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            SizedBox(height: 20),
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    'Score: $correctCount/$totalQuestions',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '$percentage%',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: percentage >= 80 ? Colors.green : Colors.red,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    percentageMessage(),
                    style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Review Your Answers",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 15),
            ...questions.asMap().entries.map((entry) {
              int index = entry.key;
              Questions question = entry.value;
              bool isCorrect = storeAnswer[index] == question.correctAnswer;

              return Container(
                margin: EdgeInsets.only(bottom: 15),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: isCorrect ? Colors.green : Colors.red,
                  border: Border.all(
                    color: isCorrect ? Colors.green : Colors.red,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Q${index + 1}: ${question.text}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your Answer: ${storeAnswer[index]}',
                      style: TextStyle(
                        fontSize: 13,
                        color: isCorrect ? Colors.green[800] : Colors.red[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (!isCorrect)
                      Text(
                        'Correct Answer: ${question.correctAnswer}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.green[800],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    SizedBox(height: 10),
                    Icon(
                      isCorrect ? Icons.check_circle : Icons.cancel,
                      color: isCorrect ? Colors.green[800] : Colors.red[800],
                    ),
                    Text(
                      isCorrect ? 'Correct!' : 'Incorrect!',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: isCorrect ? Colors.green[800] : Colors.red[800],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
