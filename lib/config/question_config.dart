

class Questions{
  Questions(this.text, this.answers,this.correctAnswer);

  String text;
  List<String> answers;
  String correctAnswer;
  

  List<String> answershuffle(){
  var item= List.of(answers);
   item.shuffle();
   return item; 

}

}
