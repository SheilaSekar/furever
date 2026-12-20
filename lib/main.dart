import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/welcome_screen.dart'; 

void main() {
  runApp(const FurEverApp());
}

class FurEverApp extends StatelessWidget {
  const FurEverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FurEver - Adopsi Hewan',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8742A), 
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.fredokaTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE8742A),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      home: const WelcomeScreen(),
    );
  }
}