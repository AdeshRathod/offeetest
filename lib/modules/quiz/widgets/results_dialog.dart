import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResultsDialog extends StatelessWidget {
  const ResultsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Results'),
      content: const Text('You scored 80%'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
