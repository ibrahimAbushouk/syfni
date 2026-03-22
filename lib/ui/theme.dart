import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color bluishClr = Color(0xFF4e5ae8);
const Color yellowClr = Color(0xFFFFB746);
const Color pinkClr = Color(0xFFff4667);
const Color white = Colors.white;
const Color darkGreyClr = Color(0xFF121212);
const Color darkHeaderClr = Color(0xFF424242);
const Color primaryClr = bluishClr;

class Themes {
  static final light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: white,
      foregroundColor: Colors.black,
      elevation: 0,
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkGreyClr,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkHeaderClr,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
}

TextStyle subHeadingStyle(bool isDark) {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: isDark ? Colors.grey[400] : Colors.grey,
    ),
  );
}

TextStyle headingStyle(bool isDark) {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: isDark ? Colors.white : Colors.black,
    ),
  );
}

TextStyle titlegStyle(bool isDark) {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: isDark ? Colors.white : Colors.black,
    ),
  );
}

TextStyle subtitlegStyle(bool isDark) {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: isDark ? Colors.grey[100] : Colors.grey[400],
    ),
  );
}
