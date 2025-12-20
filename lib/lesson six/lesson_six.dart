import 'package:flutter/material.dart';

enum Gender { male, female }

class LessonSixScreen extends StatefulWidget {
  const LessonSixScreen({super.key});

  @override
  State<LessonSixScreen> createState() => _LessonSixScreenState();
}

class _LessonSixScreenState extends State<LessonSixScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  Gender _selectedGender = Gender.male;

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  List<String> interests = [
    "Flutter Development",
    "Web Development",
    "UI/UX Design",
    "Digital Marketing",
  ];

  List selectedInterests = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text(
          "Registration Form",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                hint: Text("Enter your name"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: phoneController,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.call),
                hint: Text("Enter your phone"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: RadioListTile(
                  value: Gender.male,
                  groupValue: _selectedGender,
                  title: Text("Male"),
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value!;
                    });
                  },
                ),
              ),
              Expanded(
                child: RadioListTile(
                  value: Gender.female,
                  groupValue: _selectedGender,

                  title: Text("Female"),
                  onChanged: (value) {
                    setState(() {
                      _selectedGender = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            margin: EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Text(
              "Interests or Services",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),
          ...interests.map((e) {
            return CheckboxListTile(
              value: selectedInterests.contains(e),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (value) {
                print("VALUE $value");
                setState(() {
                  if (value == true) {
                    selectedInterests.add(e);
                  } else {
                    selectedInterests.remove(e);
                  }
                });
              },
              title: Text(e),
            );
          }).toList(),

          SizedBox(height: 16),
          Container(
            margin: EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Text(
              "Selected date and Time",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: ListTile(
                  onTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2050),
                      initialDate: DateTime.now(),
                    );

                    selectedDate = date ?? DateTime.now();
                    setState(() {});
                  },
                  leading: Icon(Icons.calendar_month),
                  title: Text(
                    "${selectedDate.year}/${selectedDate.month}/${selectedDate.day}",
                  ),
                ),
              ),
              Expanded(
                child: ListTile(
                  onTap: () async {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );

                    selectedTime = time!;
                    setState(() {});
                  },
                  leading: Icon(Icons.data_usage_rounded),
                  title: Text(
                    "${selectedTime.hour}:${selectedTime.minute} ${selectedTime.period.name}",
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text;
              final phone = phoneController.text;

              if (name.isEmpty || phone.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("NAME OR PHONE is required")),
                );

                return;
              }
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Container();
                },
              );
              // showDialog(
              //   context: context,
              //   builder: (context) {
              //     return AlertDialog(
              //       title: Text("Confirmation"),
              //       content: Text("Are you sure you wanna save?"),
              //       actions: [
              //         TextButton(
              //           onPressed: () {
              //             Navigator.pop(context);
              //           },
              //           child: Text("Yes"),
              //         ),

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
            child: Text("SUBMIT"),
          ),
        ],
      ),
    );
  }
}
