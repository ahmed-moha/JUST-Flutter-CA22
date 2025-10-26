import 'package:ca_222/lesson%203/abwaan_class.dart';
import 'package:flutter/material.dart';

class AbwanDetail extends StatelessWidget {
  const AbwanDetail({super.key, required this.abwan});
  final AbwaanClass abwan;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Abwan detail")),

      body: Column(
        children: [
          Text(abwan.name, style: TextStyle(fontSize: 30)),

          Text(abwan.desc ?? ""),
        ],
      ),
    );
  }
}
