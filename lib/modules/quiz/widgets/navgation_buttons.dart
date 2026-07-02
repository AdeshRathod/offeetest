import 'package:flutter/material.dart';
import 'package:offeetest/widgets/custom_buttons.dart';

class NavgationButtons extends StatelessWidget {
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final int questionIndex;
  const NavgationButtons({
    super.key,
    this.onPrevious,
    this.onNext,
    required this.questionIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomButton(
          onPressed: onPrevious!,
          title: 'Previous',
          backgroundColor: Colors.grey,
          textColor: Colors.white,
        ),
        CustomButton(
          onPressed: onNext!,
          title: 'Next',
          backgroundColor: Colors.blue,
          textColor: Colors.white,
        ),
      ],
    );
  }
}
