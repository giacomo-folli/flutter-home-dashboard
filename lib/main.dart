import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inspo/pages/home_page.dart';
import 'package:inspo/theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await Supabase.initialize(
    url: dotenv.env['VITE_SUPABASE_URL']!,
    // supabase_flutter 2.x still names this parameter `anonKey`;
    // `publishableKey` arrives in the next major version.
    anonKey: dotenv.env['VITE_SUPABASE_ANON_KEY']!,
  );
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
