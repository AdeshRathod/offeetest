import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:offeetest/modules/quiz/quiz_screen.dart';
import 'package:offeetest/routes/app_pages.dart';
import 'package:offeetest/routes/app_routes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: AppRoutes.quiz,
      getPages: AppPages.pages,
    );
  }
}
