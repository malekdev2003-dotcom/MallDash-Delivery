import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:last_edit2/login/Login_screen.dart';

// Firebase packages
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // هذا الملف تم إنشاؤه بعد flutterfire configure

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // مهم قبل Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPaintBaselinesEnabled = false;
  runApp(const MyApp(title: 'MallDash Delivery'));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        scaffoldBackgroundColor: Colors.grey[200],
        fontFamily: 'IBMPlexSansArabic',
      ),
      home: LoginPage(title: this.title),
    );
  }
}
