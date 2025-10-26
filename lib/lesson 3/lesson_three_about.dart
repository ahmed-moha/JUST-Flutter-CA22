import 'package:flutter/material.dart';

class lessonThreeAbout extends StatelessWidget {
  const lessonThreeAbout({super.key});

  @override
  Widget build(BuildContext context) {
    Map info = ModalRoute.of(context)?.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(title: Text("Lesson three about")),
      body: Column(
        children: [
          Text("MY NAME IS : ${info['name']} ${info['age']} ", style: TextStyle(fontSize: 50)),
        ],
      ),
    );
  }
}
