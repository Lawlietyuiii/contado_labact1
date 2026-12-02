import 'package:flutter/material.dart';

// Values used in many places: the app name and colors for the app.
// Change these values to fit your own app.

// Enhancement 4: the name of the social media app.
const String appName = 'Kwentuhan';

// Enhancement 5: the color palette (purple theme).
// The names are kept from Lab 1A so the screens keep working.
class AppColors {
  AppColors._();

  // Main brand color, used for the app bar title and the like button.
  // (The name stays facebookBlue because the screens already use it.)
  static const Color facebookBlue = Color(0xFF6C3CE0);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color lightGrey = Color(0xFFEDE8FA);
  static const Color background = Color(0xFFF4F1FB);
}
