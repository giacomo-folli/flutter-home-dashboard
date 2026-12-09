import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inspo/pages/home_page.dart';
import 'package:inspo/theme.dart';

final _theme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: kBackdrop,
  colorScheme: ColorScheme.light(
    primary: kInk,
    onPrimary: Colors.white,
    surface: Colors.white,
    onSurface: kInk,
  ),
  dividerColor: kDivider,
  dividerTheme: DividerThemeData(color: kDivider, thickness: 1),
);

void main() {
  runApp(const InspoApp());
}

class InspoApp extends StatelessWidget {
  const InspoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _theme.copyWith(
        textTheme: GoogleFonts.interTextTheme().apply(
          bodyColor: kInk,
          displayColor: kInk,
        ),
      ),
      home: const HomePage(),
    );
  }
}
