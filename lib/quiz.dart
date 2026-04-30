import 'package:chap3/home.dart';
import 'package:chap3/model/questions_model.dart';
import 'package:chap3/questions.dart';
import 'package:chap3/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  Widget? screenState;
  List<String> storeAnswer = [];
  @override
  void initState() {
    super.initState();
    screenState = Home(switchScreen);
  }

  void switchScreen() {
    storeAnswer = [];

    setState(() {
      screenState = Question(callAnswers);
    });
  }

  void callAnswers(String answer) {
    storeAnswer.add(answer);
    if (storeAnswer.length == questions.length) {
      setState(() {
        screenState = Result(questions, storeAnswer);
      });
    }
  }

  @override
  Widget build(context) {
    return ProviderScope(child: 
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter,
              colors: [Colors.pinkAccent, Colors.yellowAccent],
            ),
          ),
          child: screenState,
        ),
      ),
    )
    );
  }
}
