import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button(this.text, this.execute,{super.key});
  final String text;
  final Function() execute;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      icon: Icon(Icons.play_arrow),
      onPressed: execute,

      label: Text(text),
    );
  }
}
