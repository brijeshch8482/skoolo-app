import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppGradients {
  const AppGradients._(); // no instance

  /// 🔵 Home / Header dynamic gradient
  static Gradient headerGradient(double t) {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.topRight,
      colors: [
        Color.lerp(AppColors.primary, Colors.white, t)!,
        Color.lerp(AppColors.textPrimary, Colors.white, t)!,
      ],
    );
  }

  /// 🔵 Static blue gradient (utility screens)
  static const Gradient blueHeader = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.topRight,
    colors: [
      AppColors.primary,
      AppColors.textPrimary,
    ],
  );
}
