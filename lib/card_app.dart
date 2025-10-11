import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardApp extends StatelessWidget {
  const CardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0f4c5c),
      appBar: AppBar(
        backgroundColor: Color(0xff0f4c5c),
        title: Text(
          "My Card",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        leading: Icon(Icons.arrow_back, color: Colors.white),
        elevation: 8,
        shadowColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: EdgeInsets.only(top: 20),
                padding: EdgeInsets.all(8),
                child: ClipOval(child: Image.asset("images/img.jpg")),
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(width: 5, color: Colors.white),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Text("Name", style: TextStyle(fontSize: 20, color: Colors.white)),

            Text(
              "Mohamed Abdi Hassan",
              style: GoogleFonts.rubikScribble(
                fontSize: 50,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                // fontFamily: "DancingScript",
              ),
            ),
            SizedBox(height: 20),
            Text("Work", style: TextStyle(fontSize: 20, color: Colors.white)),
            Text(
              "Graphic desiner",
              style: TextStyle(
                fontSize: 26,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),
            Text("Email", style: TextStyle(fontSize: 20, color: Colors.white)),
            Row(
              children: [
                Icon(Icons.email, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  "ahmedmoha@gmail.com",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Text("Phone", style: TextStyle(fontSize: 20, color: Colors.white)),
            Row(
              children: [
                Icon(Icons.phone, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  "61XXXXXXXX",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
