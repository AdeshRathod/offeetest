import 'package:get/get.dart';
import 'package:offeetest/modules/quiz/quiz_controller.dart';
import 'package:offeetest/services/quiz_service.dart';

class QuizBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(QuizController());
    Get.put(QuizService());
  }
}
