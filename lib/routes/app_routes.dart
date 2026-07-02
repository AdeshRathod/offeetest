import 'package:flutter/src/widgets/framework.dart';
import 'package:offeetest/modules/quiz/quiz_screen.dart';

class AppRoutes {
  static const String quiz = '/quiz';
  static const String home = '/home';

  static Map<String, WidgetBuilder> pages = {
    quiz: (context) => const QuizScreen(),
  };
}
