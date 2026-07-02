import 'package:flutter/material.dart';

class TimerWidget extends StatelessWidget {
  final int seconds;

  const TimerWidget({super.key, required this.seconds});

  @override
  Widget build(BuildContext context) {
    final remainingSeconds = seconds % 60;
    return Text(
      'Time :$remainingSeconds',
      style: TextStyle(
        fontSize: 16,
        color: Colors.red,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
