import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zip Basket',
      // Modern Light Theme
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA), // Slightly cleaner white/grey
        primaryColor: Colors.black,
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F9FA),
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        colorScheme: const ColorScheme.light(secondary: Color(0xFFD4AF37)),
      ),
      // Modern Dark Theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F11), // Deeper, richer black
        primaryColor: Colors.white,
        cardColor: const Color(0xFF1A1A1C), // Slightly elevated grey for cards
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F0F11),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        colorScheme: const ColorScheme.dark(secondary: Color(0xFFD4AF37)),
      ),
      themeMode: _themeMode,
      home: HomeScreen(
        toggleTheme: toggleTheme,
        // Pass the state so HomeScreen knows which icon to show
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}