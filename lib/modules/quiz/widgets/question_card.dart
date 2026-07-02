import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:offeetest/data/models/questions_model.dart';

class QuestionCard extends StatelessWidget {
  final QuestionsModel question;
  const QuestionCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [Text(question.questionText)]),
      ),
    );
  }
}
