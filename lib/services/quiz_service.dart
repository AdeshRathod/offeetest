import 'dart:convert';
import 'package:flutter/services.dart';

import '../data/models/quiz_model.dart';

class QuizService {
  Future<QuizModel> getQuiz() async {
    await Future.delayed(const Duration(seconds: 1));

    final jsonString = await rootBundle.loadString('assets/quiz.json');
    final jsonResponse = jsonDecode(jsonString);
    return QuizModel.fromJson(jsonResponse);
  }
}
