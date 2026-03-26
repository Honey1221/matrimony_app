// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/interest_model.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/pages/admin_login_page.dart';
//
// class InterestReceivedPage extends StatelessWidget {
//   final User currentUser;
//   const InterestReceivedPage({super.key, required this.currentUser});
//
//   @override
//   Widget build(BuildContext context) {
//     final received =
//     interests.where((i) => i.to == currentUser.email).toList();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Interests Received'),
//         backgroundColor: Color(0xFFE91E63),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.admin_panel_settings),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => AdminLoginPage(),
//                 ),
//               );
//             },
//           )
//         ],
//       ),
//       body: received.isEmpty
//           ? Center(child: Text('No interests yet'))
//           : ListView.builder(
//         itemCount: received.length,
//         itemBuilder: (context, index) {
//           final i = received[index];
//           return Card(
//             margin: EdgeInsets.all(12),
//             child: ListTile(
//               title: Text('From: ${i.from}'),
//               subtitle: Text('Status: ${i.status}'),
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
import 'package:matrimony_app/pages/admin_login_page.dart';

class InterestReceivedPage extends StatefulWidget {
  final User currentUser;
  const InterestReceivedPage({super.key, required this.currentUser});

  @override
  State<InterestReceivedPage> createState() => _InterestReceivedPageState();
}

class _InterestReceivedPageState extends State<InterestReceivedPage> {

  List<Map<String, dynamic>> received = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// 🔥 Load from DB
  Future<void> loadData() async {
    final data = await DatabaseHelper.instance
        .getReceivedInterests(widget.currentUser.email);

    setState(() {
      received = data;
    });
  }

  Color getStatusColor(String status) {
    if (status == "approved") return Colors.green;
    if (status == "rejected") return Colors.red;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interests Received'),
        backgroundColor: const Color(0xFFE91E63),
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AdminLoginPage(),
                ),
              );
            },
          )
        ],
      ),

      body: received.isEmpty
          ? const Center(child: Text('No interests yet'))
          : ListView.builder(
        itemCount: received.length,
        itemBuilder: (context, index) {

          final i = received[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE91E63),
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text('From: ${i['sender']}'),
              subtitle: Text(
                'Status: ${i['status']}',
                style: TextStyle(
                  color: getStatusColor(i['status']),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}