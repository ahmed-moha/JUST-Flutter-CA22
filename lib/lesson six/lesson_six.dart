import 'package:flutter/material.dart';

class LessonSixscreen extends StatefulWidget {
  const LessonSixscreen({super.key});

  @override
  State<LessonSixscreen> createState() => _LessonSixscreenState();
}

class _LessonSixscreenState extends State<LessonSixscreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  String phone = "";
  bool isEnabled = false;
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lesson Six Screen")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                hint: Text("Please enter your name"),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: phoneController,
              onChanged: (value) {
                print("NAME VALUE: $value");
                setState(() {
                  phone = value;
                });
              },
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hint: Text("Please enter your phone"),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Text("phone: ${phone}"),
          ElevatedButton(
            onPressed: () {
              print("NAME: ${nameController.text}");
              print("PHONE: ${phoneController.text}");
            },
            child: Text("GET DATA"),
          ),

          SwitchListTile(
            value: isEnabled,
            onChanged: (value) {
              setState(() {
                isEnabled = value;
              });
            },
            title: Text("Enable Notification"),
          ),

          CheckboxListTile(
            value: isChecked,
            onChanged: (value) {
              isChecked = value ?? false;
              setState(() {});
            },
            title: Text("course one"),
          ),

          // Radio(
          //   value: "Option 1",
          //   groupValue: "Opttion 1",
          //   enabled: true,
          //   onChanged: (value) {},
          //   autofocus: true,
          // ),
          // Radio(
          //   value: "Option 2",
          //   groupValue: "Opttion 2",

          //   onChanged: (value) {},
          //   autofocus: true,
          // ),
          ElevatedButton(
            onPressed: () async {
              // final date = await showDatePicker(
              //   context: context,
              //   initialDate: DateTime.now(),
              //   firstDate: DateTime(2000),
              //   lastDate: DateTime(2050),
              // );

              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );

              print(time);
              // ScaffoldMessenger.of(
              //   context,
              // ).showSnackBar(SnackBar(content: Text("This is snackbar")));
              // showDialog(
              //   context: context,
              //   builder: (context) {
              //     return AlertDialog(
              //       title: Text("Confirmation"),
              //       content: Text("Are you sure to exit?"),
              //       actions: [
              //         TextButton(onPressed: () {}, child: Text("Yes")),

              //         TextButton(
              //           onPressed: () {
              //             Navigator.pop(context);
              //           },
              //           child: Text("No"),
              //         ),
              //       ],
              //     );
              //   },
              // );
            },
            child: Text("Show dailoge"),
          ),
        ],
      ),
    );
  }
}
