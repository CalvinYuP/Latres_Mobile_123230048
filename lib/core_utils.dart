import 'package:flutter/material.dart';

// --- API Constants ---
class ApiEndpoints {
  static const String baseUrl = "https://api.tvmaze.com";
  static const String shows = "$baseUrl/shows";
}

// --- App Colors & Theme ---
class AppColors {
  static const Color background = Color(0xFF121212);
  static const Color primary = Color(0xFFE50914);
  static const Color cardColor = Color(0xFF1E1E1E);
  static const Color textWhite = Colors.white;
  static const Color textGrey = Colors.grey;
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(color: AppColors.textWhite, fontSize: 24, fontWeight: FontWeight.bold);
  static const TextStyle subHeading = TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.w600);
  static const TextStyle bodyText = TextStyle(color: AppColors.textGrey, fontSize: 14);
}


String stripHtmlIfNeeded(String text) {
  return text.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
}