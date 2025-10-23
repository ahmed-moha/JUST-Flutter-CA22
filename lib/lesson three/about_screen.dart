import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  // String? name;
  // int? age;
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Map info = ModalRoute.of(context)?.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(title: Text('About Screen')),
      body: Center(
        child: Text(info['age'].toString(), style: TextStyle(fontSize: 50)),
      ),
    );
  }
}
