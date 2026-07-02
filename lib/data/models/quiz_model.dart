import 'package:offeetest/data/models/questions_model.dart';

class QuizModel {
  final int quizDuration;
  final int totalMarks;
  final int passingMarks;
  final String instructions;
  final List<QuestionsModel> questions;

  QuizModel({
    required this.quizDuration,
    required this.totalMarks,
    required this.passingMarks,
    required this.instructions,
    required this.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      quizDuration: json['quiz_duration'],
      totalMarks: json['total_marks'],
      passingMarks: json['passing_marks'],
      instructions: json['instructions'],
      questions: json['questions']
          .map<QuestionsModel>((x) => QuestionsModel.fromJson(x))
          .toList(),
    );
  }
}
