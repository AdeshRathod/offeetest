import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:offeetest/data/models/quiz_model.dart';
import 'package:offeetest/data/models/questions_model.dart';
import 'package:offeetest/data/models/subquestions_model.dart';
import 'package:offeetest/data/models/options_model.dart';
import 'package:offeetest/modules/quiz/widgets/results_dialog.dart';
import 'package:offeetest/services/quiz_service.dart';

class QuizController extends GetxController {
  final QuizService _quizService = QuizService();
  
  Rx<QuizModel?> quiz = Rxn<QuizModel>();
  RxInt currentQuestionIndex = 0.obs;
  RxInt remainingSeconds = 0.obs;
  Timer? _timer;

  // Track answers: Key is questionId/subQuestionId, Value is answer text/option text
  final RxMap<String, String> answers = <String, String>{}.obs;

  // Track scores
  final RxDouble obtainedScore = 0.0.obs;
  final RxBool isPassed = false.obs;
  final RxBool isSubmitted = false.obs;

  @override
  void onInit() {
    super.onInit();
    getQuiz();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void getQuiz() async {
    try {
      final loadedQuiz = await _quizService.getQuiz();
      quiz.value = loadedQuiz;
      remainingSeconds.value = loadedQuiz.quizDuration;
      startTimer();
    } catch (e) {
      print('Error loading quiz: $e');
    }
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        _timer?.cancel();
        submitQuiz();
      }
    });
  }

  void nextQuestion() {
    if (quiz.value != null && currentQuestionIndex.value < quiz.value!.questions.length - 1) {
      currentQuestionIndex.value++;
    }
  }

  void previousQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;
    }
  }

  void selectOption(String questionOrSubQuestionId, String optionText) {
    answers[questionOrSubQuestionId] = optionText;
  }

  void saveSubjectiveAnswer(String questionOrSubQuestionId, String answerText) {
    answers[questionOrSubQuestionId] = answerText;
  }

  String? getAnswer(String questionOrSubQuestionId) {
    return answers[questionOrSubQuestionId];
  }

  void submitQuiz() {
    if (isSubmitted.value) return;
    
    _timer?.cancel();
    calculateResults();
    isSubmitted.value = true;

    print('--- QUIZ SUBMITTED ---');
    print('Total Marks Obtained: ${obtainedScore.value}');
    print('Passed: ${isPassed.value}');
    print('Passing Marks: ${quiz.value?.passingMarks}');
    print('Answers submitted: $answers');
    print('----------------------');

    if (Get.context != null) {
      showDialog(
        context: Get.context!,
        builder: (context) => const ResultsDialog(),
      );
    }
  }

  void calculateResults() {
    if (quiz.value == null) return;
    double score = 0.0;
    for (var question in quiz.value!.questions) {
      if (question.hasSubQuestions) {
        for (var subQuestion in question.subQuestions) {
          score += _calculateSubQuestionScore(subQuestion);
        }
      } else {
        score += _calculateMainQuestionScore(question);
      }
    }
    obtainedScore.value = score;
    isPassed.value = score >= quiz.value!.passingMarks;
  }

  double _calculateMainQuestionScore(QuestionsModel question) {
    final userAnswer = answers[question.questionId];
    if (userAnswer == null || userAnswer.trim().isEmpty) {
      return 0.0;
    }

    if (question.questionType.toLowerCase() == 'objective') {
      OptionsModel? selectedOption;
      for (var opt in question.options) {
        if (opt.optionText == userAnswer) {
          selectedOption = opt;
          break;
        }
      }
      if (selectedOption != null && selectedOption.isCorrect) {
        return question.positiveMarks;
      } else {
        return -question.negativeMarks;
      }
    } else if (question.questionType.toLowerCase() == 'subjective') {
      final correctKey = question.answerKey?.trim() ?? '';
      if (correctKey.isEmpty) {
        return question.positiveMarks;
      }
      if (userAnswer.trim().toLowerCase() == correctKey.toLowerCase()) {
        return question.positiveMarks;
      } else {
        return -question.negativeMarks;
      }
    }
    return 0.0;
  }

  double _calculateSubQuestionScore(SubQuestionModel subQuestion) {
    final userAnswer = answers[subQuestion.subQuestionId];
    if (userAnswer == null || userAnswer.trim().isEmpty) {
      return 0.0;
    }

    if (subQuestion.questionType.toLowerCase() == 'objective') {
      OptionsModel? selectedOption;
      for (var opt in subQuestion.options) {
        if (opt.optionText == userAnswer) {
          selectedOption = opt;
          break;
        }
      }
      if (selectedOption != null && selectedOption.isCorrect) {
        return subQuestion.positiveMarks;
      } else {
        return -subQuestion.negativeMarks;
      }
    } else if (subQuestion.questionType.toLowerCase() == 'subjective') {
      final correctKey = subQuestion.answerKey?.trim() ?? '';
      if (correctKey.isEmpty) {
        return subQuestion.positiveMarks;
      }
      if (userAnswer.trim().toLowerCase() == correctKey.toLowerCase()) {
        return subQuestion.positiveMarks;
      } else {
        return -subQuestion.negativeMarks;
      }
    }
    return 0.0;
  }
}
