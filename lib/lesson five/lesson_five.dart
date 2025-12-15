import 'package:flutter/material.dart';

import 'screens/lesson_five_home_screen.dart';

class LessonFive extends StatefulWidget {
  const LessonFive({super.key});

  @override
  State<LessonFive> createState() => _LessonFiveState();
}

class _LessonFiveState extends State<LessonFive> {
  int currentIndex = 0;

  List screens = [
    LessonFiveHomeScreen(),

    SelectableText(
      "Setting screen",
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    ),

    Text(
      "Profile screen",
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: Drawer(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: DrawerHeader(
                    child: Text("drawer Header"),
                    decoration: BoxDecoration(color: Colors.blue),
                  ),
                ),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),

                ListTile(leading: Icon(Icons.home), title: Text("Home")),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Settings"),
                ),
                ListTile(leading: Icon(Icons.person), title: Text("Profile")),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          title: Text('Lesson Five'),
          backgroundColor: Colors.blue,
          bottom: TabBar(
            labelColor: Colors.white,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.settings), text: "Settings"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            LessonFiveHomeScreen(),

            SelectableText(
              "Setting screen",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            Text(
              "Profile screen",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        // bottomNavigationBar: BottomNavigationBar(
        //   backgroundColor: Colors.blue,
        //   selectedItemColor: Colors.white,
        //   currentIndex: currentIndex,
        //   onTap: (index) {
        //     print("SELECTED INDEX $index");
        //     currentIndex = index;
        //     setState(() {});
        //   },
        //   items: [
        //     BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.settings),
        //       label: "Settings",
        //     ),
        //     BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        //   ],
        // ),
      ),
    );
  }
}
