import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget{
  const AnswerButton( this.text,this.execute,{super.key});
  final String text;
  final void Function() execute;

  @override
  Widget build(context){
    return OutlinedButton.icon(
      icon: Icon(Icons.play_arrow),

      onPressed: execute,
      style: OutlinedButton.styleFrom(
 
        foregroundColor:Colors.white,
        padding: EdgeInsets.all(10)
      ),
      label: Text(text),

    );
  }
}