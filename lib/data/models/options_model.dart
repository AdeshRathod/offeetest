class OptionsModel {
  final String optionText;
  final bool isCorrect;

  OptionsModel({required this.optionText, required this.isCorrect});

  factory OptionsModel.fromJson(Map<String, dynamic> json) {
    return OptionsModel(
      optionText: json['option_text'],
      isCorrect: json['is_correct'],
    );
  }
}
