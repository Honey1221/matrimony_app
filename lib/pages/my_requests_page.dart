// // import 'package:flutter/material.dart';
// // import '../models/interest_model.dart';
// // import '../models/user_model.dart';
// //
// // class MyRequestsPage extends StatefulWidget {
// //   final User currentUser;
// //   const MyRequestsPage({super.key, required this.currentUser});
// //
// //   @override
// //   State<MyRequestsPage> createState() => _MyRequestsPageState();
// // }
// //
// // class _MyRequestsPageState extends State<MyRequestsPage>
// //     with SingleTickerProviderStateMixin {
// //
// //   late TabController _tabController;
// //
// //   @override
// //   void initState() {
// //     _tabController = TabController(length: 2, vsync: this);
// //     super.initState();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final sent = interests
// //         .where((i) => i.from == widget.currentUser.email)
// //         .toList();
// //
// //     final received = interests
// //         .where((i) => i.to == widget.currentUser.email)
// //         .toList();
// //
// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: Text("My Requests"),
// //         backgroundColor: Color(0xFFE91E63),
// //         centerTitle: true,
// //         bottom: TabBar(
// //           controller: _tabController,
// //           indicatorColor: Colors.white,
// //           tabs: [
// //             Tab(text: "Sent"),
// //             Tab(text: "Received"),
// //           ],
// //         ),
// //       ),
// //       body: TabBarView(
// //         controller: _tabController,
// //         children: [
// //
// //           /// ================= SENT =================
// //           sent.isEmpty
// //               ? Center(child: Text("No Sent Requests"))
// //               : ListView.builder(
// //             padding: EdgeInsets.all(16),
// //             itemCount: sent.length,
// //             itemBuilder: (context, index) {
// //               final i = sent[index];
// //
// //               return Card(
// //                 elevation: 4,
// //                 margin: EdgeInsets.only(bottom: 18),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(18),
// //                 ),
// //                 child: Padding(
// //                   padding: EdgeInsets.all(16),
// //                   child: Row(
// //                     children: [
// //
// //                       CircleAvatar(
// //                         backgroundColor:
// //                         Color(0xFFE91E63),
// //                         child: Icon(Icons.person,
// //                             color: Colors.white),
// //                       ),
// //
// //                       SizedBox(width: 15),
// //
// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                           children: [
// //                             Text(
// //                               i.to,
// //                               style: TextStyle(
// //                                 fontSize: 16,
// //                                 fontWeight:
// //                                 FontWeight.bold,
// //                               ),
// //                             ),
// //                             SizedBox(height: 6),
// //                             Text(
// //                               "Status: ${i.status}",
// //                               style: TextStyle(
// //                                 color: i.status ==
// //                                     "approved"
// //                                     ? Colors.green
// //                                     : i.status ==
// //                                     "rejected"
// //                                     ? Colors.red
// //                                     : Colors.orange,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //
// //           /// ================= RECEIVED =================
// //           received.isEmpty
// //               ? Center(
// //               child: Text("No Received Requests"))
// //               : ListView.builder(
// //             padding: EdgeInsets.all(16),
// //             itemCount: received.length,
// //             itemBuilder: (context, index) {
// //               final i = received[index];
// //
// //               return Card(
// //                 elevation: 4,
// //                 margin: EdgeInsets.only(bottom: 18),
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(18),
// //                 ),
// //                 child: Padding(
// //                   padding: EdgeInsets.all(16),
// //                   child: Column(
// //                     crossAxisAlignment:
// //                     CrossAxisAlignment.start,
// //                     children: [
// //
// //                       Row(
// //                         children: [
// //                           CircleAvatar(
// //                             backgroundColor:
// //                             Color(0xFFE91E63),
// //                             child: Icon(Icons.person,
// //                                 color:
// //                                 Colors.white),
// //                           ),
// //                           SizedBox(width: 15),
// //                           Expanded(
// //                             child: Text(
// //                               i.from,
// //                               style:
// //                               TextStyle(
// //                                 fontSize: 16,
// //                                 fontWeight:
// //                                 FontWeight.bold,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //
// //                       SizedBox(height: 12),
// //
// //                       Divider(),
// //
// //                       SizedBox(height: 10),
// //
// //                       Text(
// //                         "Status: ${i.status}",
// //                         style: TextStyle(
// //                           color: i.status ==
// //                               "approved"
// //                               ? Colors.green
// //                               : i.status ==
// //                               "rejected"
// //                               ? Colors.red
// //                               : Colors.orange,
// //                         ),
// //                       ),
// //
// //                       SizedBox(height: 15),
// //
// //                       if (i.status == 'pending')
// //                         Row(
// //                           children: [
// //                             Expanded(
// //                               child:
// //                               ElevatedButton(
// //                                 style:
// //                                 ElevatedButton
// //                                     .styleFrom(
// //                                   backgroundColor:
// //                                   Colors.green,
// //                                   shape:
// //                                   RoundedRectangleBorder(
// //                                     borderRadius:
// //                                     BorderRadius
// //                                         .circular(
// //                                         12),
// //                                   ),
// //                                 ),
// //                                 onPressed: () {
// //                                   setState(() {
// //                                     i.status =
// //                                     'approved';
// //                                   });
// //                                 },
// //                                 child:
// //                                 Text(
// //                                   "Accept",
// //                                   style: TextStyle(
// //                                       color: Colors
// //                                           .white),
// //                                 ),
// //                               ),
// //                             ),
// //                             SizedBox(
// //                                 width: 12),
// //                             Expanded(
// //                               child:
// //                               ElevatedButton(
// //                                 style:
// //                                 ElevatedButton
// //                                     .styleFrom(
// //                                   backgroundColor:
// //                                   Colors.red,
// //                                   shape:
// //                                   RoundedRectangleBorder(
// //                                     borderRadius:
// //                                     BorderRadius
// //                                         .circular(
// //                                         12),
// //                                   ),
// //                                 ),
// //                                 onPressed: () {
// //                                   setState(() {
// //                                     i.status =
// //                                     'rejected';
// //                                   });
// //                                 },
// //                                 child:
// //                                 Text(
// //                                   "Reject",
// //                                   style: TextStyle(
// //                                       color: Colors
// //                                           .white),
// //                                 ),
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/database/database_helper.dart';
// import '../models/user_model.dart';
//
// class MyRequestsPage extends StatefulWidget {
//   final User currentUser;
//   const MyRequestsPage({super.key, required this.currentUser});
//
//   @override
//   State<MyRequestsPage> createState() => _MyRequestsPageState();
// }
//
// class _MyRequestsPageState extends State<MyRequestsPage>
//     with SingleTickerProviderStateMixin {
//
//   late TabController _tabController;
//
//   List<Map<String, dynamic>> sent = [];
//   List<Map<String, dynamic>> received = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     loadData();
//   }
//
//   /// 🔥 Load data from DB
//   Future<void> loadData() async {
//     final db = await DatabaseHelper.instance.database;
//
//     final sentData = await db.query(
//       'interests',
//       where: 'sender = ?',
//       whereArgs: [widget.currentUser.email],
//     );
//
//     final receivedData = await db.query(
//       'interests',
//       where: 'receiver = ?',
//       whereArgs: [widget.currentUser.email],
//     );
//
//     setState(() {
//       sent = sentData;
//       received = receivedData;
//     });
//   }
//
//   /// 🔥 Update status
//   Future<void> updateStatus(int id, String status, String sender) async {
//
//     await DatabaseHelper.instance.updateInterestStatus(id, status);
//
//     /// 🔥 If approved → create meeting
//     if (status == 'approved') {
//       await DatabaseHelper.instance.createMeeting({
//         'user1': sender,
//         'user2': widget.currentUser.email,
//         'date': 'To be decided',
//         'place': 'To be decided',
//       });
//     }
//
//     loadData(); // refresh UI
//   }
//
//   Color getStatusColor(String status) {
//     if (status == "approved") return Colors.green;
//     if (status == "rejected") return Colors.red;
//     return Colors.orange;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: Text("My Requests"),
//         backgroundColor: Color(0xFFE91E63),
//         centerTitle: true,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Colors.white,
//           tabs: const [
//             Tab(text: "Sent"),
//             Tab(text: "Received"),
//           ],
//         ),
//       ),
//
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//
//           /// ================= SENT =================
//           sent.isEmpty
//               ? Center(child: Text("No Sent Requests"))
//               : ListView.builder(
//             padding: EdgeInsets.all(16),
//             itemCount: sent.length,
//             itemBuilder: (context, index) {
//
//               final i = sent[index];
//
//               return Card(
//                 margin: EdgeInsets.only(bottom: 18),
//                 child: ListTile(
//                   leading: CircleAvatar(
//                     backgroundColor: Color(0xFFE91E63),
//                     child: Icon(Icons.person, color: Colors.white),
//                   ),
//                   title: Text(i['receiver']),
//                   subtitle: Text(
//                     "Status: ${i['status']}",
//                     style: TextStyle(
//                       color: getStatusColor(i['status']),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//
//           /// ================= RECEIVED =================
//           received.isEmpty
//               ? Center(child: Text("No Received Requests"))
//               : ListView.builder(
//             padding: EdgeInsets.all(16),
//             itemCount: received.length,
//             itemBuilder: (context, index) {
//
//               final i = received[index];
//
//               return Card(
//                 margin: EdgeInsets.only(bottom: 18),
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Row(
//                         children: [
//                           CircleAvatar(
//                             backgroundColor: Color(0xFFE91E63),
//                             child: Icon(Icons.person, color: Colors.white),
//                           ),
//                           SizedBox(width: 15),
//                           Expanded(
//                             child: Text(
//                               i['sender'],
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       SizedBox(height: 12),
//                       Divider(),
//                       SizedBox(height: 10),
//
//                       Text(
//                         "Status: ${i['status']}",
//                         style: TextStyle(
//                           color: getStatusColor(i['status']),
//                         ),
//                       ),
//
//                       SizedBox(height: 15),
//
//                       if (i['status'] == 'pending')
//                         Row(
//                           children: [
//                             Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green,
//                                 ),
//                                 onPressed: () {
//                                   updateStatus(i['id'], 'approved', i['sender']);
//                                 },
//                                 child: Text("Accept",
//                                     style: TextStyle(color: Colors.white)),
//                               ),
//                             ),
//                             SizedBox(width: 12),
//                             Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.red,
//                                 ),
//                                 onPressed: () {
//                                   updateStatus(i['id'], 'rejected', i['sender']);
//                                 },
//                                 child: Text("Reject",
//                                     style: TextStyle(color: Colors.white)),
//                               ),
//                             ),
//                           ],
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import '../models/user_model.dart';

class MyRequestsPage extends StatefulWidget {
  final User currentUser;
  const MyRequestsPage({super.key, required this.currentUser});

  @override
  State<MyRequestsPage> createState() => _MyRequestsPageState();
}

class _MyRequestsPageState extends State<MyRequestsPage>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  List<Map<String, dynamic>> sent = [];
  List<Map<String, dynamic>> received = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    loadData();
  }

  /// 🔥 Load data from DB
  Future<void> loadData() async {
    final db = await DatabaseHelper.instance.database;

    final sentData = await db.query(
      'interests',
      where: 'sender = ?',
      whereArgs: [widget.currentUser.email],
    );

    final receivedData = await db.query(
      'interests',
      where: 'receiver = ?',
      whereArgs: [widget.currentUser.email],
    );

    setState(() {
      sent = sentData;
      received = receivedData;
    });
  }

  /// 🔥 Update status
  Future<void> updateStatus(int id, String status, String sender) async {

    await DatabaseHelper.instance.updateInterestStatus(id, status);

    if (status == 'approved') {
      await DatabaseHelper.instance.createMeeting({
        'user1': sender,
        'user2': widget.currentUser.email,
        'date': 'To be decided',
        'place': 'To be decided',
      });
    }

    loadData();
  }

  Color getStatusColor(String status) {
    if (status == "approved") return Colors.green;
    if (status == "rejected") return Colors.red;
    return Colors.orange;
  }

  @override
  void dispose() {
    _tabController.dispose(); // ✅ important fix
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("My Requests"),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "Sent"),
            Tab(text: "Received"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [

          /// ================= SENT =================
          sent.isEmpty
              ? const Center(child: Text("No Sent Requests"))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sent.length,
            itemBuilder: (context, index) {

              final i = sent[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE91E63),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(i['receiver']),
                  subtitle: Text(
                    "Status: ${i['status']}",
                    style: TextStyle(
                      color: getStatusColor(i['status']),
                    ),
                  ),
                ),
              );
            },
          ),

          /// ================= RECEIVED =================
          received.isEmpty
              ? const Center(child: Text("No Received Requests"))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: received.length,
            itemBuilder: (context, index) {

              final i = received[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFE91E63),
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              i['sender'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 10),

                      Text(
                        "Status: ${i['status']}",
                        style: TextStyle(
                          color: getStatusColor(i['status']),
                        ),
                      ),

                      const SizedBox(height: 15),

                      if (i['status'] == 'pending')
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                                onPressed: () {
                                  updateStatus(i['id'], 'approved', i['sender']);
                                },
                                child: const Text("Accept",
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                onPressed: () {
                                  updateStatus(i['id'], 'rejected', i['sender']);
                                },
                                child: const Text("Reject",
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}