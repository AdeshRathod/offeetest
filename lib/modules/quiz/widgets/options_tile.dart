import 'package:flutter/material.dart';
import 'package:offeetest/data/models/options_model.dart';

class QuestionTile extends StatelessWidget {
  final OptionsModel option;
  final String? selectedOption;
  const QuestionTile({super.key, required this.option, this.selectedOption});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selectedOption == option.optionText
              ? Colors.blue
              : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Radio(
            value: option.optionText,
            groupValue: selectedOption,
            onChanged: (value) {},
          ),
          Text(option.optionText),
        ],
      ),
    );
  }
}
