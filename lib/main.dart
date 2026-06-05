import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/plans_screen.dart';
import 'screens/faq_screen.dart';

void main() {
  runApp(const DisneyPlusApp());
}

class DisneyPlusApp extends StatelessWidget {
  const DisneyPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Disney+',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A1A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00D4FF), // cyan Disney+
          secondary: Color(0xFF00D4FF),
          surface: Color(0xFF0F1B2D),
        ),
        // Tipo 1: Roboto (body general)
        textTheme: ThemeData.dark().textTheme.copyWith(
          headlineLarge: const TextStyle(
            fontFamily: 'AlumniSansSC', // títulos grandes
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          headlineMedium: const TextStyle(
            fontFamily: 'AlumniSansSC', // títulos de sección
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          titleLarge: const TextStyle(
            fontFamily: 'Michroma', // precios y planes
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
          bodyLarge: const TextStyle(
            fontFamily: 'RobotoCondensed', // body general
            fontSize: 16,
            color: Colors.white70,
          ),
          bodyMedium: const TextStyle(
            fontFamily: 'RobotoCondensed',
            fontSize: 14,
            color: Colors.white60,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00D4FF),
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            textStyle: GoogleFonts.roboto(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              letterSpacing: 1.2,
            ),
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1A2333),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 4,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: GoogleFonts.oswald(fontSize: 20, color: Colors.white),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/plans': (context) => const PlansScreen(),
        '/faq': (context) => const FaqScreen(),
      },
    );
  }
}
