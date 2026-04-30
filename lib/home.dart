import 'package:chap3/button.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
   const Home(this.behave,{super.key});

  final void Function() behave;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("asset/image/book.png", height: 150),

          Text(
            "QUIZ MASTER PRO",
            style: TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 50),
          Text(
            "Powered by",
            style: TextStyle(
              fontSize: 13,
              color: const Color.fromARGB(170, 255, 255, 255),
            ),
          ),
          Text(
            "Empire Tech",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 70),

          Button("start quizz", behave),
        ],
      ),
    );
  }
}
