import 'package:ca_222/lesson%20seven/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondScreenLessonSeven extends StatelessWidget {
  SecondScreenLessonSeven({super.key});
  final controller = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second screen")),

      body: Center(
        child: Text(
          "${controller.counter}",
          style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
