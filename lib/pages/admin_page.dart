// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:matrimony_app/models/interest_model.dart';
// // // // // import 'package:matrimony_app/pages/login_page.dart';
// // // // // import 'admin_meeting_page.dart';
// // // // //
// // // // // class AdminPage extends StatefulWidget {
// // // // //   const AdminPage({super.key});
// // // // //
// // // // //   @override
// // // // //   State<AdminPage> createState() => _AdminPageState();
// // // // // }
// // // // //
// // // // // class _AdminPageState extends State<AdminPage>
// // // // //     with SingleTickerProviderStateMixin {
// // // // //
// // // // //   late TabController _tabController;
// // // // //
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _tabController = TabController(length: 2, vsync: this);
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   void dispose() {
// // // // //     _tabController.dispose();
// // // // //     super.dispose();
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //
// // // // //     final pending =
// // // // //     interests.where((i) => i.status == 'pending').toList();
// // // // //
// // // // //     final approved =
// // // // //     interests.where((i) => i.status == 'approved').toList();
// // // // //
// // // // //     return Scaffold(
// // // // //       backgroundColor: Colors.grey.shade100,
// // // // //       appBar: AppBar(
// // // // //         title: Text('Admin Panel'),
// // // // //         centerTitle: true,
// // // // //         backgroundColor: Color(0xFFE91E63),
// // // // //         actions: [
// // // // //           IconButton(
// // // // //             icon: Icon(Icons.logout),
// // // // //             onPressed: () {
// // // // //               Navigator.pushAndRemoveUntil(
// // // // //                 context,
// // // // //                 MaterialPageRoute(
// // // // //                     builder: (_) => LoginPage()),
// // // // //                     (route) => false,
// // // // //               );
// // // // //             },
// // // // //           ),
// // // // //         ],
// // // // //         bottom: TabBar(
// // // // //           controller: _tabController,
// // // // //           indicatorColor: Colors.white,
// // // // //           tabs: [
// // // // //             Tab(text: "Pending"),
// // // // //             Tab(text: "Approved"),
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //       body: TabBarView(
// // // // //         controller: _tabController,
// // // // //         children: [
// // // // //
// // // // //           /// ================= PENDING (VIEW ONLY) =================
// // // // //           pending.isEmpty
// // // // //               ? Center(child: Text('No pending interests'))
// // // // //               : ListView.builder(
// // // // //             padding: EdgeInsets.all(16),
// // // // //             itemCount: pending.length,
// // // // //             itemBuilder: (context, index) {
// // // // //               final i = pending[index];
// // // // //
// // // // //               return Card(
// // // // //                 elevation: 4,
// // // // //                 margin: EdgeInsets.only(bottom: 18),
// // // // //                 shape: RoundedRectangleBorder(
// // // // //                   borderRadius: BorderRadius.circular(18),
// // // // //                 ),
// // // // //                 child: Padding(
// // // // //                   padding: EdgeInsets.all(16),
// // // // //                   child: Column(
// // // // //                     crossAxisAlignment:
// // // // //                     CrossAxisAlignment.start,
// // // // //                     children: [
// // // // //
// // // // //                       Row(
// // // // //                         children: [
// // // // //                           CircleAvatar(
// // // // //                             backgroundColor:
// // // // //                             Color(0xFFE91E63),
// // // // //                             child: Icon(Icons.person,
// // // // //                                 color: Colors.white),
// // // // //                           ),
// // // // //                           SizedBox(width: 12),
// // // // //                           Expanded(
// // // // //                             child: Text(
// // // // //                               "${i.from} → ${i.to}",
// // // // //                               style: TextStyle(
// // // // //                                 fontSize: 16,
// // // // //                                 fontWeight:
// // // // //                                 FontWeight.bold,
// // // // //                               ),
// // // // //                             ),
// // // // //                           ),
// // // // //                         ],
// // // // //                       ),
// // // // //
// // // // //                       SizedBox(height: 12),
// // // // //                       Divider(),
// // // // //                       SizedBox(height: 12),
// // // // //
// // // // //                       Container(
// // // // //                         width: double.infinity,
// // // // //                         padding: EdgeInsets.symmetric(
// // // // //                             vertical: 10),
// // // // //                         decoration: BoxDecoration(
// // // // //                           color:
// // // // //                           Colors.orange.shade100,
// // // // //                           borderRadius:
// // // // //                           BorderRadius.circular(
// // // // //                               12),
// // // // //                         ),
// // // // //                         child: Center(
// // // // //                           child: Text(
// // // // //                             "Status: Pending",
// // // // //                             style: TextStyle(
// // // // //                               color: Colors.orange,
// // // // //                               fontWeight:
// // // // //                               FontWeight.bold,
// // // // //                             ),
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               );
// // // // //             },
// // // // //           ),
// // // // //
// // // // //           /// ================= APPROVED =================
// // // // //           approved.isEmpty
// // // // //               ? Center(child: Text('No approved interests'))
// // // // //               : ListView.builder(
// // // // //             padding: EdgeInsets.all(16),
// // // // //             itemCount: approved.length,
// // // // //             itemBuilder: (context, index) {
// // // // //               final i = approved[index];
// // // // //
// // // // //               return Card(
// // // // //                 elevation: 4,
// // // // //                 margin:
// // // // //                 EdgeInsets.only(bottom: 18),
// // // // //                 shape: RoundedRectangleBorder(
// // // // //                   borderRadius:
// // // // //                   BorderRadius.circular(18),
// // // // //                 ),
// // // // //                 child: Padding(
// // // // //                   padding:
// // // // //                   EdgeInsets.all(16),
// // // // //                   child: Column(
// // // // //                     children: [
// // // // //
// // // // //                       Row(
// // // // //                         children: [
// // // // //                           CircleAvatar(
// // // // //                             backgroundColor:
// // // // //                             Color(0xFFE91E63),
// // // // //                             child: Icon(
// // // // //                                 Icons.favorite,
// // // // //                                 color:
// // // // //                                 Colors.white),
// // // // //                           ),
// // // // //                           SizedBox(width: 12),
// // // // //                           Expanded(
// // // // //                             child: Text(
// // // // //                               "${i.from} & ${i.to}",
// // // // //                               style:
// // // // //                               TextStyle(
// // // // //                                 fontSize: 16,
// // // // //                                 fontWeight:
// // // // //                                 FontWeight
// // // // //                                     .bold,
// // // // //                               ),
// // // // //                             ),
// // // // //                           ),
// // // // //                         ],
// // // // //                       ),
// // // // //
// // // // //                       SizedBox(height: 12),
// // // // //                       Divider(),
// // // // //                       SizedBox(height: 12),
// // // // //
// // // // //                       SizedBox(
// // // // //                         width: double.infinity,
// // // // //                         child: ElevatedButton(
// // // // //                           style: ElevatedButton
// // // // //                               .styleFrom(
// // // // //                             backgroundColor:
// // // // //                             i.meetingFixed
// // // // //                                 ? Colors.orange
// // // // //                                 : Color(
// // // // //                                 0xFFE91E63),
// // // // //                             shape:
// // // // //                             RoundedRectangleBorder(
// // // // //                               borderRadius:
// // // // //                               BorderRadius
// // // // //                                   .circular(
// // // // //                                   12),
// // // // //                             ),
// // // // //                             padding:
// // // // //                             EdgeInsets.symmetric(
// // // // //                                 vertical:
// // // // //                                 14),
// // // // //                           ),
// // // // //                           onPressed: () {
// // // // //
// // // // //                             if (i.meetingFixed !=
// // // // //                                 true) {
// // // // //                               setState(() {
// // // // //                                 i.meetingFixed =
// // // // //                                 true;
// // // // //                               });
// // // // //                             }
// // // // //
// // // // //                             Navigator.push(
// // // // //                               context,
// // // // //                               MaterialPageRoute(
// // // // //                                 builder: (_) =>
// // // // //                                     AdminMeetingPage(
// // // // //                                       interest: i,
// // // // //                                     ),
// // // // //                               ),
// // // // //                             );
// // // // //                           },
// // // // //                           child: Text(
// // // // //                             i.meetingFixed
// // // // //                                 ? "Update Meeting"
// // // // //                                 : "Fix Meeting",
// // // // //                             style:
// // // // //                             TextStyle(
// // // // //                               color:
// // // // //                               Colors.white,
// // // // //                             ),
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               );
// // // // //             },
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // //
// // // // import 'package:flutter/material.dart';
// // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // import 'package:matrimony_app/pages/login_page.dart';
// // // // import 'admin_meeting_page.dart';
// // // //
// // // // class AdminPage extends StatefulWidget {
// // // //   const AdminPage({super.key});
// // // //
// // // //   @override
// // // //   State<AdminPage> createState() => _AdminPageState();
// // // // }
// // // //
// // // // class _AdminPageState extends State<AdminPage>
// // // //     with SingleTickerProviderStateMixin {
// // // //
// // // //   late TabController _tabController;
// // // //
// // // //   List<Map<String, dynamic>> pending = [];
// // // //   List<Map<String, dynamic>> approved = [];
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _tabController = TabController(length: 2, vsync: this);
// // // //     loadData();
// // // //   }
// // // //
// // // //   /// 🔥 Load interests from DB
// // // //   Future<void> loadData() async {
// // // //     final db = await DatabaseHelper.instance.database;
// // // //
// // // //     final pendingData = await db.query(
// // // //       'interests',
// // // //       where: 'status = ?',
// // // //       whereArgs: ['pending'],
// // // //     );
// // // //
// // // //     final approvedData = await db.query(
// // // //       'interests',
// // // //       where: 'status = ?',
// // // //       whereArgs: ['approved'],
// // // //     );
// // // //
// // // //     setState(() {
// // // //       pending = pendingData;
// // // //       approved = approvedData;
// // // //     });
// // // //   }
// // // //
// // // //   @override
// // // //   void dispose() {
// // // //     _tabController.dispose();
// // // //     super.dispose();
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //
// // // //     return Scaffold(
// // // //       backgroundColor: Colors.grey.shade100,
// // // //       appBar: AppBar(
// // // //         title: Text('Admin Panel'),
// // // //         centerTitle: true,
// // // //         backgroundColor: Color(0xFFE91E63),
// // // //         actions: [
// // // //           IconButton(
// // // //             icon: Icon(Icons.logout),
// // // //             onPressed: () {
// // // //               Navigator.pushAndRemoveUntil(
// // // //                 context,
// // // //                 MaterialPageRoute(builder: (_) => LoginPage()),
// // // //                     (route) => false,
// // // //               );
// // // //             },
// // // //           ),
// // // //         ],
// // // //         bottom: TabBar(
// // // //           controller: _tabController,
// // // //           indicatorColor: Colors.white,
// // // //           tabs: const [
// // // //             Tab(text: "Pending"),
// // // //             Tab(text: "Approved"),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //
// // // //       body: TabBarView(
// // // //         controller: _tabController,
// // // //         children: [
// // // //
// // // //           /// ================= PENDING =================
// // // //           pending.isEmpty
// // // //               ? const Center(child: Text('No pending interests'))
// // // //               : ListView.builder(
// // // //             padding: const EdgeInsets.all(16),
// // // //             itemCount: pending.length,
// // // //             itemBuilder: (context, index) {
// // // //
// // // //               final i = pending[index];
// // // //
// // // //               return Card(
// // // //                 margin: const EdgeInsets.only(bottom: 18),
// // // //                 child: ListTile(
// // // //                   leading: const CircleAvatar(
// // // //                     backgroundColor: Color(0xFFE91E63),
// // // //                     child: Icon(Icons.person, color: Colors.white),
// // // //                   ),
// // // //                   title: Text("${i['sender']} → ${i['receiver']}"),
// // // //                   subtitle: const Text(
// // // //                     "Status: Pending",
// // // //                     style: TextStyle(color: Colors.orange),
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //
// // // //           /// ================= APPROVED =================
// // // //           approved.isEmpty
// // // //               ? const Center(child: Text('No approved interests'))
// // // //               : ListView.builder(
// // // //             padding: const EdgeInsets.all(16),
// // // //             itemCount: approved.length,
// // // //             itemBuilder: (context, index) {
// // // //
// // // //               final i = approved[index];
// // // //
// // // //               final isFixed = (i['meetingFixed'] ?? 0) == 1;
// // // //
// // // //               return Card(
// // // //                 margin: const EdgeInsets.only(bottom: 18),
// // // //                 child: Padding(
// // // //                   padding: const EdgeInsets.all(16),
// // // //                   child: Column(
// // // //                     children: [
// // // //
// // // //                       Row(
// // // //                         children: [
// // // //                           const CircleAvatar(
// // // //                             backgroundColor: Color(0xFFE91E63),
// // // //                             child: Icon(Icons.favorite,
// // // //                                 color: Colors.white),
// // // //                           ),
// // // //                           const SizedBox(width: 12),
// // // //                           Expanded(
// // // //                             child: Text(
// // // //                               "${i['sender']} & ${i['receiver']}",
// // // //                               style: const TextStyle(
// // // //                                 fontWeight: FontWeight.bold,
// // // //                               ),
// // // //                             ),
// // // //                           ),
// // // //                         ],
// // // //                       ),
// // // //
// // // //                       const SizedBox(height: 12),
// // // //                       const Divider(),
// // // //                       const SizedBox(height: 12),
// // // //
// // // //                       SizedBox(
// // // //                         width: double.infinity,
// // // //                         child: ElevatedButton(
// // // //                           style: ElevatedButton.styleFrom(
// // // //                             backgroundColor: isFixed
// // // //                                 ? Colors.orange
// // // //                                 : const Color(0xFFE91E63),
// // // //                           ),
// // // //                           onPressed: () async {
// // // //
// // // //                             /// 🔥 Update meetingFixed in DB
// // // //                             if (!isFixed) {
// // // //                               await DatabaseHelper.instance.database.then(
// // // //                                     (db) => db.update(
// // // //                                   'interests',
// // // //                                   {'meetingFixed': 1},
// // // //                                   where: 'id = ?',
// // // //                                   whereArgs: [i['id']],
// // // //                                 ),
// // // //                               );
// // // //                             }
// // // //
// // // //                             Navigator.push(
// // // //                               context,
// // // //                               MaterialPageRoute(
// // // //                                 builder: (_) => AdminMeetingPage(
// // // //                                   interest: i, // map pass
// // // //                                 ),
// // // //                               ),
// // // //                             ).then((_) => loadData()); // refresh
// // // //                           },
// // // //                           child: Text(
// // // //                             isFixed ? "Update Meeting" : "Fix Meeting",
// // // //                             style: const TextStyle(color: Colors.white),
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:matrimony_app/database/database_helper.dart';
// // // import 'package:matrimony_app/models/interest_model.dart';
// // // import 'package:matrimony_app/pages/login_page.dart';
// // // import 'admin_meeting_page.dart';
// // //
// // // class AdminPage extends StatefulWidget {
// // //   const AdminPage({super.key});
// // //
// // //   @override
// // //   State<AdminPage> createState() => _AdminPageState();
// // // }
// // //
// // // class _AdminPageState extends State<AdminPage>
// // //     with SingleTickerProviderStateMixin {
// // //
// // //   late TabController _tabController;
// // //
// // //   List<Interest> pending = [];
// // //   List<Interest> approved = [];
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _tabController = TabController(length: 2, vsync: this);
// // //     loadData();
// // //   }
// // //
// // //   /// 🔥 Load interests from DB
// // //   Future<void> loadData() async {
// // //
// // //     final db = await DatabaseHelper.instance.database;
// // //
// // //     final pendingData = await db.query(
// // //       'interests',
// // //       where: 'status = ?',
// // //       whereArgs: ['pending'],
// // //     );
// // //
// // //     final approvedData = await db.query(
// // //       'interests',
// // //       where: 'status = ?',
// // //       whereArgs: ['approved'],
// // //     );
// // //
// // //     setState(() {
// // //       pending = pendingData.map((e) => Interest.fromMap(e)).toList();
// // //       approved = approvedData.map((e) => Interest.fromMap(e)).toList();
// // //     });
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     _tabController.dispose();
// // //     super.dispose();
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //
// // //     return Scaffold(
// // //       backgroundColor: Colors.grey.shade100,
// // //       appBar: AppBar(
// // //         title: const Text('Admin Panel'),
// // //         centerTitle: true,
// // //         backgroundColor: const Color(0xFFE91E63),
// // //         actions: [
// // //           IconButton(
// // //             icon: const Icon(Icons.logout),
// // //             onPressed: () {
// // //               Navigator.pushAndRemoveUntil(
// // //                 context,
// // //                 MaterialPageRoute(builder: (_) => LoginPage()),
// // //                     (route) => false,
// // //               );
// // //             },
// // //           ),
// // //         ],
// // //         bottom: TabBar(
// // //           controller: _tabController,
// // //           indicatorColor: Colors.white,
// // //           tabs: const [
// // //             Tab(text: "Pending"),
// // //             Tab(text: "Approved"),
// // //           ],
// // //         ),
// // //       ),
// // //
// // //       body: TabBarView(
// // //         controller: _tabController,
// // //         children: [
// // //
// // //           /// ================= PENDING =================
// // //           pending.isEmpty
// // //               ? const Center(child: Text('No pending interests'))
// // //               : ListView.builder(
// // //             padding: const EdgeInsets.all(16),
// // //             itemCount: pending.length,
// // //             itemBuilder: (context, index) {
// // //
// // //               final i = pending[index];
// // //
// // //               return Card(
// // //                 margin: const EdgeInsets.only(bottom: 18),
// // //                 child: ListTile(
// // //                   leading: const CircleAvatar(
// // //                     backgroundColor: Color(0xFFE91E63),
// // //                     child: Icon(Icons.person, color: Colors.white),
// // //                   ),
// // //                   title: Text("${i.sender} → ${i.receiver}"),
// // //                   subtitle: const Text(
// // //                     "Status: Pending",
// // //                     style: TextStyle(color: Colors.orange),
// // //                   ),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //
// // //           /// ================= APPROVED =================
// // //           approved.isEmpty
// // //               ? const Center(child: Text('No approved interests'))
// // //               : ListView.builder(
// // //             padding: const EdgeInsets.all(16),
// // //             itemCount: approved.length,
// // //             itemBuilder: (context, index) {
// // //
// // //               // final i = approved[index];
// // //               final i = Interest.fromMap(approved[index]);
// // //
// // //               return Card(
// // //                 margin: const EdgeInsets.only(bottom: 18),
// // //                 child: Padding(
// // //                   padding: const EdgeInsets.all(16),
// // //                   child: Column(
// // //                     children: [
// // //
// // //                       Row(
// // //                         children: [
// // //                           const CircleAvatar(
// // //                             backgroundColor: Color(0xFFE91E63),
// // //                             child: Icon(Icons.favorite,
// // //                                 color: Colors.white),
// // //                           ),
// // //                           const SizedBox(width: 12),
// // //                           Expanded(
// // //                             child: Text(
// // //                               "${i.sender} & ${i.receiver}",
// // //                               style: const TextStyle(
// // //                                 fontWeight: FontWeight.bold,
// // //                               ),
// // //                             ),
// // //                           ),
// // //                         ],
// // //                       ),
// // //
// // //                       const SizedBox(height: 12),
// // //                       const Divider(),
// // //                       const SizedBox(height: 12),
// // //
// // //                       // SizedBox(
// // //                       //   width: double.infinity,
// // //                       //   child: ElevatedButton(
// // //                       //     style: ElevatedButton.styleFrom(
// // //                       //       backgroundColor: i.meetingFixed
// // //                       //           ? Colors.orange
// // //                       //           : const Color(0xFFE91E63),
// // //                       //     ),
// // //                       //     onPressed: () async {
// // //                       //
// // //                       //       /// 🔥 update meetingFixed
// // //                       //       if (!i.meetingFixed) {
// // //                       //         await DatabaseHelper.instance.updateInterestStatus(
// // //                       //           i.id!,
// // //                       //           'approved',
// // //                       //         );
// // //                       //
// // //                       //         await DatabaseHelper.instance.database.then(
// // //                       //               (db) => db.update(
// // //                       //             'interests',
// // //                       //             {'meetingFixed': 1},
// // //                       //             where: 'id = ?',
// // //                       //             whereArgs: [i.id],
// // //                       //           ),
// // //                       //         );
// // //                       //       }
// // //                       //
// // //                       //       Navigator.push(
// // //                       //         context,
// // //                       //         MaterialPageRoute(
// // //                       //           builder: (_) => AdminMeetingPage(
// // //                       //             interest: i, // ✅ now correct
// // //                       //           ),
// // //                       //         ),
// // //                       //       ).then((_) => loadData());
// // //                       //     },
// // //                       //     child: Text(
// // //                       //       i.meetingFixed
// // //                       //           ? "Update Meeting"
// // //                       //           : "Fix Meeting",
// // //                       //       style: const TextStyle(color: Colors.white),
// // //                       //     ),
// // //                       //   ),
// // //                       // ),
// // //
// // //                       SizedBox(
// // //                         width: double.infinity,
// // //                         child: ElevatedButton(
// // //                           style: ElevatedButton.styleFrom(
// // //                             backgroundColor: i.meetingFixed
// // //                                 ? Colors.orange
// // //                                 : const Color(0xFFE91E63),
// // //                           ),
// // //                           onPressed: () async {
// // //
// // //                             if (!i.meetingFixed) {
// // //
// // //                               await DatabaseHelper.instance.database.then(
// // //                                     (db) => db.update(
// // //                                   'interests',
// // //                                   {'meetingFixed': 1},
// // //                                   where: 'id = ?',
// // //                                   whereArgs: [i.id],
// // //                                 ),
// // //                               );
// // //                             }
// // //
// // //                             Navigator.push(
// // //                               context,
// // //                               MaterialPageRoute(
// // //                                 builder: (_) => AdminMeetingPage(
// // //                                   interest: i, // ✅ NOW PERFECT
// // //                                 ),
// // //                               ),
// // //                             ).then((_) => loadData());
// // //                           },
// // //                           child: Text(
// // //                             i.meetingFixed ? "Update Meeting" : "Fix Meeting",
// // //                             style: const TextStyle(color: Colors.white),
// // //                           ),
// // //                         ),
// // //                       )
// // //                     ],
// // //                   ),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/database/database_helper.dart';
// // import 'package:matrimony_app/models/interest_model.dart';
// // import 'package:matrimony_app/pages/login_page.dart';
// // import 'admin_meeting_page.dart';
// //
// // class AdminPage extends StatefulWidget {
// //   const AdminPage({super.key});
// //
// //   @override
// //   State<AdminPage> createState() => _AdminPageState();
// // }
// //
// // class _AdminPageState extends State<AdminPage>
// //     with SingleTickerProviderStateMixin {
// //
// //   late TabController _tabController;
// //
// //   List<Interest> pending = [];
// //   List<Interest> approved = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: 2, vsync: this);
// //     loadData();
// //   }
// //
// //   /// 🔥 Load Data from DB
// //   Future<void> loadData() async {
// //
// //     final db = await DatabaseHelper.instance.database;
// //
// //     final pendingData = await db.query(
// //       'interests',
// //       where: 'status = ?',
// //       whereArgs: ['pending'],
// //     );
// //
// //     final approvedData = await db.query(
// //       'interests',
// //       where: 'status = ?',
// //       whereArgs: ['approved'],
// //     );
// //
// //     setState(() {
// //       pending = pendingData.map((e) => Interest.fromMap(e)).toList();
// //       approved = approvedData.map((e) => Interest.fromMap(e)).toList();
// //     });
// //   }
// //
// //   /// 🔥 APPROVE INTEREST
// //   Future<void> approveInterest(int id) async {
// //     await DatabaseHelper.instance.updateInterestStatus(id, 'approved');
// //     loadData();
// //   }
// //
// //   @override
// //   void dispose() {
// //     _tabController.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: const Text('Admin Panel'),
// //         centerTitle: true,
// //         backgroundColor: const Color(0xFFE91E63),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.logout),
// //             onPressed: () {
// //               Navigator.pushAndRemoveUntil(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => LoginPage()),
// //                     (route) => false,
// //               );
// //             },
// //           ),
// //         ],
// //         bottom: TabBar(
// //           controller: _tabController,
// //           tabs: const [
// //             Tab(text: "Pending"),
// //             Tab(text: "Approved"),
// //           ],
// //         ),
// //       ),
// //
// //       body: TabBarView(
// //         controller: _tabController,
// //         children: [
// //
// //           /// ================= PENDING =================
// //           pending.isEmpty
// //               ? const Center(child: Text('No pending interests'))
// //               : ListView.builder(
// //             padding: const EdgeInsets.all(16),
// //             itemCount: pending.length,
// //             itemBuilder: (context, index) {
// //
// //               final i = pending[index];
// //
// //               return Card(
// //                 margin: const EdgeInsets.only(bottom: 16),
// //                 child: ListTile(
// //                   leading: const CircleAvatar(
// //                     backgroundColor: Color(0xFFE91E63),
// //                     child: Icon(Icons.person, color: Colors.white),
// //                   ),
// //                   title: Text("${i.sender} → ${i.receiver}"),
// //                   subtitle: const Text(
// //                     "Pending Approval",
// //                     style: TextStyle(color: Colors.orange),
// //                   ),
// //
// //                   /// 🔥 APPROVE BUTTON
// //                   trailing: ElevatedButton(
// //                     onPressed: () => approveInterest(i.id!),
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.green,
// //                     ),
// //                     child: const Text("Approve"),
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //
// //           /// ================= APPROVED =================
// //           approved.isEmpty
// //               ? const Center(child: Text('No approved interests'))
// //               : ListView.builder(
// //             padding: const EdgeInsets.all(16),
// //             itemCount: approved.length,
// //             itemBuilder: (context, index) {
// //
// //               final i = approved[index];
// //
// //               return Card(
// //                 margin: const EdgeInsets.only(bottom: 16),
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(16),
// //                   child: Column(
// //                     children: [
// //
// //                       Row(
// //                         children: [
// //                           const CircleAvatar(
// //                             backgroundColor: Color(0xFFE91E63),
// //                             child: Icon(Icons.favorite, color: Colors.white),
// //                           ),
// //                           const SizedBox(width: 10),
// //                           Expanded(
// //                             child: Text(
// //                               "${i.sender} & ${i.receiver}",
// //                               style: const TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //
// //                       const SizedBox(height: 10),
// //                       const Divider(),
// //                       const SizedBox(height: 10),
// //
// //                       /// 🔥 FIX / UPDATE MEETING
// //                       SizedBox(
// //                         width: double.infinity,
// //                         child: ElevatedButton(
// //                           onPressed: () async {
// //
// //                             /// set meetingFixed = 1
// //                             if (!i.meetingFixed) {
// //                               await DatabaseHelper.instance.database.then(
// //                                     (db) => db.update(
// //                                   'interests',
// //                                   {'meetingFixed': 1},
// //                                   where: 'id = ?',
// //                                   whereArgs: [i.id],
// //                                 ),
// //                               );
// //                             }
// //
// //                             Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                 builder: (_) => AdminMeetingPage(
// //                                   interest: i,
// //                                 ),
// //                               ),
// //                             ).then((_) => loadData());
// //                           },
// //                           style: ElevatedButton.styleFrom(
// //                             backgroundColor: i.meetingFixed
// //                                 ? Colors.orange
// //                                 : const Color(0xFFE91E63),
// //                           ),
// //                           child: Text(
// //                             i.meetingFixed
// //                                 ? "Update Meeting"
// //                                 : "Fix Meeting",
// //                           ),
// //                         ),
// //                       )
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
// import 'package:matrimony_app/models/interest_model.dart';
// import 'package:matrimony_app/pages/login_page.dart';
// import 'admin_meeting_page.dart';
//
// class AdminPage extends StatefulWidget {
//   const AdminPage({super.key});
//
//   @override
//   State<AdminPage> createState() => _AdminPageState();
// }
//
// class _AdminPageState extends State<AdminPage>
//     with SingleTickerProviderStateMixin {
//
//   late TabController _tabController;
//
//   List<Interest> pending = [];
//   List<Interest> approved = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     loadData();
//   }
//
//   /// 🔥 Load interests from DB
//   Future<void> loadData() async {
//
//     final db = await DatabaseHelper.instance.database;
//
//     final pendingData = await db.query(
//       'interests',
//       where: 'status = ?',
//       whereArgs: ['pending'],
//     );
//
//     final approvedData = await db.query(
//       'interests',
//       where: 'status = ?',
//       whereArgs: ['approved'],
//     );
//
//     setState(() {
//       pending = pendingData.map((e) => Interest.fromMap(e)).toList();
//       approved = approvedData.map((e) => Interest.fromMap(e)).toList();
//     });
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text('Admin Panel'),
//         centerTitle: true,
//         backgroundColor: const Color(0xFFE91E63),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () {
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => LoginPage()),
//                     (route) => false,
//               );
//             },
//           ),
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Colors.white,
//           tabs: const [
//             Tab(text: "Pending"),
//             Tab(text: "Approved"),
//           ],
//         ),
//       ),
//
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//
//           /// ================= PENDING =================
//           pending.isEmpty
//               ? const Center(child: Text('No pending interests'))
//               : ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: pending.length,
//             itemBuilder: (context, index) {
//
//               final i = pending[index];
//
//               return Card(
//                 margin: const EdgeInsets.only(bottom: 18),
//                 child: ListTile(
//                   leading: const CircleAvatar(
//                     backgroundColor: Color(0xFFE91E63),
//                     child: Icon(Icons.person, color: Colors.white),
//                   ),
//                   title: Text("${i.sender} → ${i.receiver}"),
//                   subtitle: const Text(
//                     "Status: Pending",
//                     style: TextStyle(color: Colors.orange),
//                   ),
//                 ),
//               );
//             },
//           ),
//
//           /// ================= APPROVED =================
//           approved.isEmpty
//               ? const Center(child: Text('No approved interests'))
//               : ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: approved.length,
//             itemBuilder: (context, index) {
//
//               final i = approved[index]; // ✅ FIXED (NO fromMap)
//
//               return Card(
//                 margin: const EdgeInsets.only(bottom: 18),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//
//                       Row(
//                         children: [
//                           const CircleAvatar(
//                             backgroundColor: Color(0xFFE91E63),
//                             child: Icon(Icons.favorite,
//                                 color: Colors.white),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: Text(
//                               "${i.sender} & ${i.receiver}",
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 12),
//                       const Divider(),
//                       const SizedBox(height: 12),
//
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: i.meetingFixed
//                                 ? Colors.orange
//                                 : const Color(0xFFE91E63),
//                           ),
//                           onPressed: () async {
//
//                             if (!i.meetingFixed) {
//
//                               await DatabaseHelper.instance.database.then(
//                                     (db) => db.update(
//                                   'interests',
//                                   {'meetingFixed': 1},
//                                   where: 'id = ?',
//                                   whereArgs: [i.id],
//                                 ),
//                               );
//                             }
//
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => AdminMeetingPage(
//                                   interest: i, // ✅ NOW WORKS
//                                 ),
//                               ),
//                             ).then((_) => loadData());
//                           },
//                           child: Text(
//                             i.meetingFixed
//                                 ? "Update Meeting"
//                                 : "Fix Meeting",
//                             style: const TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       )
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
import 'package:matrimony_app/models/interest_model.dart';
import 'admin_meeting_page.dart';
// ✅ NEW PAGE

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  List<Interest> pending = [];
  List<Interest> approved = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    loadData();
  }

  /// 🔥 Load interests from DB
  Future<void> loadData() async {

    final db = await DatabaseHelper.instance.database;

    final pendingData = await db.query(
      'interests',
      where: 'status = ?',
      whereArgs: ['pending'],
    );

    final approvedData = await db.query(
      'interests',
      where: 'status = ?',
      whereArgs: ['approved'],
    );

    setState(() {
      pending = pendingData.map((e) => Interest.fromMap(e)).toList();
      approved = approvedData.map((e) => Interest.fromMap(e)).toList();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Manage Interest'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE91E63),
        // actions: [
        //
        //   /// 👥 USERS PAGE BUTTON
        //   IconButton(
        //     icon: const Icon(Icons.people),
        //     onPressed: () {
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (_) => const AdminUsersPage(),
        //         ),
        //       );
        //     },
        //   ),
        //
        //   IconButton(
        //     icon: Icon(Icons.dashboard),
        //     onPressed: () {
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (_) => AdminDashboardPage(),
        //         ),
        //       );
        //     },
        //   ),
        //
        //   /// 🚪 LOGOUT
        //   IconButton(
        //     icon: const Icon(Icons.logout),
        //     onPressed: () {
        //       Navigator.pushAndRemoveUntil(
        //         context,
        //         MaterialPageRoute(builder: (_) => LoginPage()),
        //             (route) => false,
        //       );
        //     },
        //   ),
        // ],

        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: "Pending"),
            Tab(text: "Approved"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [

          /// ================= PENDING =================
          pending.isEmpty
              ? const Center(child: Text('No pending interests'))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: pending.length,
            itemBuilder: (context, index) {

              final i = pending[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE91E63),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text("${i.sender} → ${i.receiver}"),
                  subtitle: const Text(
                    "Status: Pending",
                    style: TextStyle(color: Colors.orange),
                  ),
                ),
              );
            },
          ),

          /// ================= APPROVED =================
          approved.isEmpty
              ? const Center(child: Text('No approved interests'))
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: approved.length,
            itemBuilder: (context, index) {

              final i = approved[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 18),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [

                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFE91E63),
                            child: Icon(Icons.favorite,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "${i.sender} & ${i.receiver}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: i.meetingFixed
                                ? Colors.orange
                                : const Color(0xFFE91E63),
                          ),
                          onPressed: () async {

                            if (!i.meetingFixed) {

                              await DatabaseHelper.instance.database.then(
                                    (db) => db.update(
                                  'interests',
                                  {'meetingFixed': 1},
                                  where: 'id = ?',
                                  whereArgs: [i.id],
                                ),
                              );
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AdminMeetingPage(
                                  interest: i,
                                ),
                              ),
                            ).then((_) => loadData());
                          },
                          child: Text(
                            i.meetingFixed
                                ? "Update Meeting"
                                : "Fix Meeting",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      )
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