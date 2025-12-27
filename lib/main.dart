import 'package:ca_222/contact.dart';
import 'package:ca_222/lesson%203/lesson_three_about.dart';
import 'package:ca_222/lesson%20seven/lesson_seven_home.dart';
import 'package:ca_222/lesson%20six/lesson_six.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    // Home()
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => LessonSevenHome(),
        '/about': (context) => lessonThreeAbout(),
        '/contact': (context) => Contact(),
      },
    ),
  );
}
