import 'package:flutter/material.dart';

import '../features/country/country_screen.dart';
import '../features/quiz/quiz_screen.dart';

void openCountry(BuildContext context, String code) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => CountryScreen(code: code)),
  );
}

void openQuiz(BuildContext context, String code) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => QuizScreen(code: code)),
  );
}
