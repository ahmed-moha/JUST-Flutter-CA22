import 'package:ca_222/contact.dart';
import 'package:ca_222/lesson%203/lesson_three_about.dart';
import 'package:ca_222/lesson%208/home_eight.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    // Home()
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => homeEightScreen(),
        '/about': (context) => lessonThreeAbout(),
        '/contact': (context) => Contact(),
      },
    ),
  );
}
