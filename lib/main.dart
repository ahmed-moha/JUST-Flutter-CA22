import 'package:ca_222/contact.dart';
import 'package:ca_222/lesson%203/lesson_three.dart';
import 'package:ca_222/lesson%203/lesson_three_about.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    // Home()
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => lessonthree(),
        '/about': (context) => lessonThreeAbout(),
        '/contact':(context)=>Contact()
      },
    ),
  );
}
