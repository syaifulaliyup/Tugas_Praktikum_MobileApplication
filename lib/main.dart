import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meal_app/screens/tab_screen.dart'; 

final theme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color.fromARGB(255, 131, 57, 0), 
  ),
  
  scaffoldBackgroundColor: const Color.fromARGB(255, 255, 248, 225), 
  
  textTheme: GoogleFonts.latoTextTheme().copyWith(
    bodyMedium: GoogleFonts.rubik(),
    bodyLarge: GoogleFonts.rubik(),
    titleLarge: GoogleFonts.rubik(fontWeight: FontWeight.bold),
  ),
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meal App',
      theme: theme,
      home: const TabsScreen(), 
    );
  }
}