import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Task',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFE8F5E9), // Light green background
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1DB954), // Spotify green
          foregroundColor: Colors.white, // White text
          elevation: 0, // Flat design
          centerTitle: false, // Left-aligned title (Spotify style)
        ),
      ),
      home: const HomePage(),
    );
  }
}



