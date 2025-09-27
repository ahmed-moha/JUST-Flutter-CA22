import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    print("WAA LA WACAY");
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.cyan, title: Text("My AppBar")),
        body: Column(
         
          children: [
           Container(
            margin: EdgeInsets.only(
              left: 20,
              top: 20
            ),
            padding: EdgeInsets.all(20),
            width: 200,
            height: 200,
           
            decoration: BoxDecoration(
              color: Colors.blue,
              // borderRadius: BorderRadius.circular(20),
             shape: BoxShape.circle,
              
              border: Border.all(
                width: 6,
                color: Colors.red
              )
            ),
          
           ),
           
          ],
        ),
      ),
    );
  }
}
