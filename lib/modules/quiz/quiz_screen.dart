import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:offeetest/modules/quiz/quiz_controller.dart';
import 'package:offeetest/widgets/loading.dart';

class QuizScreen extends GetView<QuizController> {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.quiz.value == null) {
          return LoadingScreen();
        }
        return Column(children: [
            
          ],
        );
      }),
    );
  }
}
