import 'package:ca_222/lesson%202/about.dart';
import 'package:ca_222/lesson%202/settings.dart';
import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int counter = 0;
  String? currentCity;
  List<String> cities = ["Cairo", "Giza", "Alex", "Aswan", "Luxor"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter App"),

        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 'settings') {
                print("Settings Clicked");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SettingsScreen();
                    },
                  ),
                );
              } else {
                print("About Clicked");
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutScreen()),
                );
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(child: Text('Settings'), value: 'settings'),
                PopupMenuItem(child: Text('About'), value: 'about'),
              ];
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton(
              value: currentCity,
              hint: Text("Select City"),
              items: cities.map((city) {
                return DropdownMenuItem(child: Text(city), value: city);
              }).toList(),
              onChanged: (value) {
                print("THE CURRENT VALUE IS : $value");
                currentCity = value;
                setState(() {});
              },
            ),
            Text(
              "$counter",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
                print(counter);
              },
              child: Text("Increment"),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
