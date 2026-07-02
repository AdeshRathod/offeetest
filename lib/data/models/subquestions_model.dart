import 'package:offeetest/data/models/options_model.dart';

class SubQuestionModel {
  final String subQuestionId;
  final String questionType;
  final String questionText;
  final List<OptionsModel> options;
  final double positiveMarks;
  final double negativeMarks;
  final bool hasSubQuestions;
  final List<SubQuestionModel> subQuestions;
  final String? answerKey;
  final int? wordLimit;

  SubQuestionModel({
    required this.subQuestionId,
    required this.questionType,
    required this.questionText,
    required this.options,
    required this.positiveMarks,
    required this.negativeMarks,
    required this.hasSubQuestions,
    required this.subQuestions,
    this.answerKey,
    this.wordLimit,
  });

  factory SubQuestionModel.fromJson(Map<String, dynamic> json) {
    return SubQuestionModel(
      subQuestionId: json['sub_question_id'] ?? '',
      questionType: json['question_type'] ?? '',
      questionText: json['question_text'] ?? '',
      options: json['options'] != null
          ? (json['options'] as List)
              .map<OptionsModel>((x) => OptionsModel.fromJson(x))
              .toList()
          : <OptionsModel>[],
      positiveMarks: (json['positive_marks'] as num?)?.toDouble() ?? 0.0,
      negativeMarks: (json['negative_marks'] as num?)?.toDouble() ?? 0.0,
      hasSubQuestions: json['has_sub_questions'] ?? false,
      subQuestions: json['sub_questions'] != null
          ? (json['sub_questions'] as List)
              .map<SubQuestionModel>((x) => SubQuestionModel.fromJson(x))
              .toList()
          : <SubQuestionModel>[],
      answerKey: json['answer_key'],
      wordLimit: json['word_limit'],
    );
  }
}
