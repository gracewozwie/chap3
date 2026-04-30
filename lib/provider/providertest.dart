import 'package:chap3/model/questions_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final test = Provider((ref){
  return questions;
});