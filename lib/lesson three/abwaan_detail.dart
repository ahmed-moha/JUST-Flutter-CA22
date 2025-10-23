import 'package:flutter/material.dart';

import 'abwan_class.dart';


class AbwaanDetail extends StatelessWidget {
  AbwaanClass abwaan;
  AbwaanDetail({super.key, required this.abwaan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Abwaan Detail')),
      body: Column(
        children: [
          Text(abwaan.name, style: TextStyle(fontSize: 30)),
          SizedBox(height: 30),
          Text(abwaan.desc ?? "", style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
