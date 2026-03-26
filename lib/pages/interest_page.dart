// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/interest_model.dart';
// import 'package:matrimony_app/models/user_model.dart';
//
// class InterestPage extends StatelessWidget {
//   final User currentUser;
//   const InterestPage({super.key, required this.currentUser});
//
//   @override
//   Widget build(BuildContext context) {
//     final received = interests
//         .where((i) => i.to == currentUser.email)
//         .toList();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Received Interests"),
//         backgroundColor: Colors.pink,
//       ),
//       body: received.isEmpty
//           ? Center(child: Text("No Interests"))
//           : ListView.builder(
//         itemCount: received.length,
//         itemBuilder: (context, index) {
//           final i = received[index];
//           return Card(
//             margin: EdgeInsets.all(12),
//             child: ListTile(
//               title: Text("From: ${i.from}"),
//               subtitle: Text("Status: ${i.status}"),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import 'package:matrimony_app/models/user_model.dart';

class InterestPage extends StatefulWidget {
  final User currentUser;
  const InterestPage({super.key, required this.currentUser});

  @override
  State<InterestPage> createState() => _InterestPageState();
}

class _InterestPageState extends State<InterestPage> {

  List<Map<String, dynamic>> received = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// 🔥 Load received interests from DB
  Future<void> loadData() async {
    final data = await DatabaseHelper.instance
        .getReceivedInterests(widget.currentUser.email);

    setState(() {
      received = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Received Interests"),
        backgroundColor: Colors.pink,
      ),

      body: received.isEmpty
          ? const Center(child: Text("No Interests"))
          : ListView.builder(
        itemCount: received.length,
        itemBuilder: (context, index) {

          final i = received[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.pink,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text("From: ${i['sender']}"),
              subtitle: Text(
                "Status: ${i['status']}",
                style: TextStyle(
                  color: i['status'] == 'approved'
                      ? Colors.green
                      : i['status'] == 'rejected'
                      ? Colors.red
                      : Colors.orange,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}