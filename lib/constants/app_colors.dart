import 'package:flutter/material.dart';

class AppColors {
  static const Color red = Color(0xFFE53935);
  static const Color purple = Color(0xFF7B1FA2);
  static const Color pink = Color(0xFFEC407A);

  static const LinearGradient background = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [purple, pink],
  );
}
