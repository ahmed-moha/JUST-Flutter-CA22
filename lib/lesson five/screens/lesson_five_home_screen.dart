import 'package:flutter/material.dart';

class LessonFiveHomeScreen extends StatelessWidget {
  const LessonFiveHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return Center(
    //   child: ListTile(
    //     onLongPress: () {

    //     },
    //     onTap: () {
    //       print("CLICKED");
    //     },
    //     leading: Icon(Icons.person, size: 30, color: Colors.blue),
    //     title: Text("Ahmed Mohamed"),
    //     subtitle: Text("61XXXXXXX"),
    //     trailing: Icon(Icons.menu),
    //   ),
    // );

    return DataTable(
      columns: [
        DataColumn(label: Text("Name")),
        DataColumn(label: Text("Address")),
        DataColumn(label: Text("Location")),
      ],
      rows: [
        DataRow(
          cells: [
            DataCell(Text("Ahmed mohamed")),
            DataCell(Text("Somalia")),
            DataCell(Text("Mogadishu")),
          ],
        ),
        DataRow(
          cells: [
            DataCell(Text("Ahmed mohamed")),
            DataCell(Text("Somalia")),
            DataCell(Text("Mogadishu")),
          ],
        ),
      ],
    );
  }
}
