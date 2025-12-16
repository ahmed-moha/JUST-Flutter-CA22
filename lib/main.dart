import 'package:ca_222/contact.dart';
import 'package:ca_222/lesson%203/lesson_three.dart';
import 'package:ca_222/lesson%203/lesson_three_about.dart';
import 'package:ca_222/lesson%20five/lesson_five.dart';
import 'package:ca_222/lesson%20four/lesson_four.dart';
import 'package:ca_222/lesson%20six/lesson_six.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    // Home()
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) =>   LessonSixscreen(),
        '/about': (context) => lessonThreeAbout(),
        '/contact':(context)=>Contact()
      },
    ),
  );
}
