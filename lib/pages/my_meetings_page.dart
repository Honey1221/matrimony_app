// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/meeting_model.dart';
// import 'package:matrimony_app/models/user_model.dart';
//
// class MyMeetingsPage extends StatelessWidget {
//   final User currentUser;
//   const MyMeetingsPage({super.key, required this.currentUser});
//
//   @override
//   Widget build(BuildContext context) {
//     final myMeetings = meetings.where((m) =>
//     m.userA == currentUser.email ||
//         m.userB == currentUser.email).toList();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('My Meetings'),
//         backgroundColor: Color(0xFFE91E63),
//         centerTitle: true,
//       ),
//       body: myMeetings.isEmpty
//           ? Center(child: Text('No meetings scheduled'))
//           : ListView.builder(
//         itemCount: myMeetings.length,
//         itemBuilder: (context, index) {
//           final m = myMeetings[index];
//           return Card(
//             margin: EdgeInsets.all(12),
//             child: ListTile(
//               title: Text(
//                   '${m.userA} ❤ ${m.userB}'),
//               subtitle: Text(
//                 'Date: ${m.dateTime}\nCity: ${m.city}\nVenue: ${m.venue}',
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:matrimony_app/models/meeting_model.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/database/database_helper.dart';

class MyMeetingsPage extends StatefulWidget {
  final User currentUser;
  const MyMeetingsPage({super.key, required this.currentUser});

  @override
  State<MyMeetingsPage> createState() => _MyMeetingsPageState();
}

class _MyMeetingsPageState extends State<MyMeetingsPage> {

  List<Meeting> myMeetings = [];

  @override
  void initState() {
    super.initState();
    loadMeetings();
  }

  Future<void> loadMeetings() async {
    try {
      final data = await DatabaseHelper.instance
          .getMeetings(widget.currentUser.email);

      setState(() {
        myMeetings =
            data.map((e) => Meeting.fromMap(e)).toList();
      });
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Meetings'),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
      ),
      body: myMeetings.isEmpty
          ? const Center(child: Text('No meetings scheduled'))
          : ListView.builder(
        itemCount: myMeetings.length,
        itemBuilder: (context, index) {

          final m = myMeetings[index];

          final date =
              "${m.dateTime.day}/${m.dateTime.month}/${m.dateTime.year}";
          final time =
              "${m.dateTime.hour.toString().padLeft(2, '0')}:${m.dateTime.minute.toString().padLeft(2, '0')}";

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text('${m.userA} ❤ ${m.userB}'),
              subtitle: Text(
                '📅 $date\n⏰ $time\n📍 ${m.city}\n🏢 ${m.venue}',
              ),
            ),
          );
        },
      ),
    );
  }
}