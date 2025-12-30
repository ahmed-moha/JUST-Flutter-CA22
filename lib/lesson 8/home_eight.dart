import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class homeEightScreen extends StatefulWidget {
  const homeEightScreen({super.key});

  @override
  State<homeEightScreen> createState() => _homeEightScreenState();
}

class _homeEightScreenState extends State<homeEightScreen> {
  String? imageUrl;
  bool isloading = false;

  Future<void> getDogImage() async {
    try {
      isloading = true;
      setState(() {});
      final response = await http.get(
        Uri.parse("https://dog.ceo/api/breeds/image/random"),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        print(json);
        imageUrl = json['message'];

        setState(() {});
      } else {
        throw "Status code not valid";
      }
    } catch (e) {
      print("ERROR $e");
    } finally {
      isloading = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text("DOG CEO")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            margin: EdgeInsets.all(30),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: imageUrl != null
                ? CachedNetworkImage(
                    imageUrl: imageUrl ?? "",
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Center(child: CircularProgressIndicator()),
                  )
                : Center(child: Text("No Dog Image")),
          ),
          SizedBox(height: 30),
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: ElevatedButton(
              onPressed: isloading
                  ? () {}
                  : () {
                      getDogImage();
                    },
              child: isloading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text("Get next dog"),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
