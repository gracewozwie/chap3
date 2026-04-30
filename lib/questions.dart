import 'package:chap3/buttonanswer.dart';
import 'package:chap3/model/questions_model.dart';
import 'package:chap3/provider/providertest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Question extends ConsumerStatefulWidget {
  const Question(this.store, {super.key});
  final void Function(String helloworld) store;
  @override
  ConsumerState<Question> createState() {
    return _Content();
  }
}

class _Content extends ConsumerState<Question> {
  var index = 0;

  void next(String stored) {
    widget.store(stored);
    setState(() {
      index++;
    });
  }

  @override
  Widget build(BuildContext context) {
    var myQuestion = ref.watch(test);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pinkAccent, Colors.blueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'question: ${index + 1}  of  ${questions.length}',
                style: TextStyle(color: Colors.white),
              ),
              Text(myQuestion[0].text),
              
              ...myQuestion[0].answershuffle().map((test) {
                return AnswerButton(test, () {
                  next(test);
                });
              }),
            ],
          ),
        ),
      ),
    );
  }
}
