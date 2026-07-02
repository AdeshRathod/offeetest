import 'package:get/get.dart';
import 'package:offeetest/modules/quiz/quiz_binding.dart';
import 'package:offeetest/modules/quiz/quiz_screen.dart';

class AppPages {
  static List<GetPage<dynamic>> get pages => [
    GetPage(
      name: '/quiz',
      page: () => const QuizScreen(),
      binding: QuizBinding(),
    ),
  ];
}
