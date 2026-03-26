import 'package:flutter/material.dart';

class MeetingSchedulePage extends StatefulWidget {
  final String userEmail;
  const MeetingSchedulePage({super.key, required this.userEmail});

  @override
  State<MeetingSchedulePage> createState() =>
      _MeetingSchedulePageState();
}

class _MeetingSchedulePageState
    extends State<MeetingSchedulePage> {

  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Schedule Meeting"),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              "Meeting with ${widget.userEmail}",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                  initialDate: DateTime.now(),
                );

                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
              child: Text("Select Date"),
            ),

            SizedBox(height: 20),

            if (selectedDate != null)
              Text(
                "Selected: ${selectedDate.toString().split(' ')[0]}",
                style: TextStyle(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}
