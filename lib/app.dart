import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'widgets/splash_gate.dart';

class AniConApp extends StatelessWidget {
  const AniConApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFFC8BC0);
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness:  Brightness.light,
    );

    return MaterialApp(
      title: 'AniCon · Condex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: baseScheme. copyWith(
          primary: const Color(0xFFFC8BC0),
          secondary: const Color(0xFF7CD1F5),
          tertiary: const Color(0xFFFDD365),
          surface: const Color(0xFFFFFBFE),
        ),
        scaffoldBackgroundColor:  const Color(0xFFFFF8FD),
        textTheme: GoogleFonts.mPlusRounded1cTextTheme(),
        useMaterial3: true,
        elevatedButtonTheme:  ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight. w700),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius:  BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors. grey. shade300),
          ),
        ),
      ),
      home: const SplashGate(child: AniConHomePage()),
    );
  }
}