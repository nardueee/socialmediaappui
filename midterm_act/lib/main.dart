import 'package:flutter/material.dart';
// Import your new main navigator screen
import 'package:midterm_act/navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '𝗦𝗼𝗿𝗰𝗲𝗿𝗲𝗿𝗕𝗼𝗼𝗸',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1.5, // Subtle shadow for the app bar
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        primarySwatch: Colors.blue,
      ),
      // Set the home property to your new MainNavigator
      home: const MainNavigator(),
    );
  }
}