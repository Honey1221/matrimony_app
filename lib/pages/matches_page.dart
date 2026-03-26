// // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // // import 'package:matrimony_app/models/interest_model.dart';
// // // // // // // // // import 'package:matrimony_app/models/user_model.dart';
// // // // // // // // //
// // // // // // // // // class MatchesPage extends StatefulWidget {
// // // // // // // // //   final User currentUser;
// // // // // // // // //   const MatchesPage({super.key, required this.currentUser});
// // // // // // // // //
// // // // // // // // //   @override
// // // // // // // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // // // // // // }
// // // // // // // // //
// // // // // // // // // class _MatchesPageState extends State<MatchesPage> {
// // // // // // // // //
// // // // // // // // //   bool isUserMatched(String email) {
// // // // // // // // //     for (var i in interests) {
// // // // // // // // //       if (i.status == 'approved') {
// // // // // // // // //         if (i.from == email || i.to == email) {
// // // // // // // // //           return true;
// // // // // // // // //         }
// // // // // // // // //       }
// // // // // // // // //     }
// // // // // // // // //     return false;
// // // // // // // // //   }
// // // // // // // // //
// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //
// // // // // // // // //     final matchList = users.where((u) {
// // // // // // // // //
// // // // // // // // //       if (u.email == widget.currentUser.email) return false;
// // // // // // // // //
// // // // // // // // //       // Hide if already matched
// // // // // // // // //       if (isUserMatched(widget.currentUser.email)) return false;
// // // // // // // // //       if (isUserMatched(u.email)) return false;
// // // // // // // // //
// // // // // // // // //       return true;
// // // // // // // // //
// // // // // // // // //     }).toList();
// // // // // // // // //
// // // // // // // // //     return Scaffold(
// // // // // // // // //       backgroundColor: Colors.grey.shade100,
// // // // // // // // //       appBar: AppBar(
// // // // // // // // //         title: Text("Matches"),
// // // // // // // // //         backgroundColor: Color(0xFFE91E63),
// // // // // // // // //         centerTitle: true,
// // // // // // // // //       ),
// // // // // // // // //       body: matchList.isEmpty
// // // // // // // // //           ? Center(
// // // // // // // // //         child: Text(
// // // // // // // // //           "No Matches Available",
// // // // // // // // //           style: TextStyle(fontSize: 16),
// // // // // // // // //         ),
// // // // // // // // //       )
// // // // // // // // //           : ListView.builder(
// // // // // // // // //         padding: EdgeInsets.all(15),
// // // // // // // // //         itemCount: matchList.length,
// // // // // // // // //         itemBuilder: (context, index) {
// // // // // // // // //           final u = matchList[index];
// // // // // // // // //
// // // // // // // // //           Interest? foundInterest;
// // // // // // // // //
// // // // // // // // //           for (var i in interests) {
// // // // // // // // //             if ((i.from == widget.currentUser.email &&
// // // // // // // // //                 i.to == u.email) ||
// // // // // // // // //                 (i.from == u.email &&
// // // // // // // // //                     i.to == widget.currentUser.email)) {
// // // // // // // // //               foundInterest = i;
// // // // // // // // //               break;
// // // // // // // // //             }
// // // // // // // // //           }
// // // // // // // // //
// // // // // // // // //           String buttonText = "Send Interest";
// // // // // // // // //           Color buttonColor = Color(0xFFE91E63);
// // // // // // // // //           bool disable = false;
// // // // // // // // //
// // // // // // // // //           if (foundInterest != null) {
// // // // // // // // //             if (foundInterest.status == 'pending') {
// // // // // // // // //               buttonText = "Pending";
// // // // // // // // //               buttonColor = Colors.orange;
// // // // // // // // //               disable = true;
// // // // // // // // //             }
// // // // // // // // //           }
// // // // // // // // //
// // // // // // // // //           return Card(
// // // // // // // // //             elevation: 4,
// // // // // // // // //             margin: EdgeInsets.only(bottom: 18),
// // // // // // // // //             shape: RoundedRectangleBorder(
// // // // // // // // //               borderRadius: BorderRadius.circular(18),
// // // // // // // // //             ),
// // // // // // // // //             child: Padding(
// // // // // // // // //               padding: EdgeInsets.all(16),
// // // // // // // // //               child: Column(
// // // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // // //                 children: [
// // // // // // // // //
// // // // // // // // //                   Row(
// // // // // // // // //                     children: [
// // // // // // // // //                       Container(
// // // // // // // // //                         decoration: BoxDecoration(
// // // // // // // // //                           shape: BoxShape.circle,
// // // // // // // // //                           border: Border.all(
// // // // // // // // //                               color: Color(0xFFE91E63),
// // // // // // // // //                               width: 2),
// // // // // // // // //                         ),
// // // // // // // // //                         child: CircleAvatar(
// // // // // // // // //                           radius: 28,
// // // // // // // // //                           backgroundColor:
// // // // // // // // //                           Color(0xFFE91E63),
// // // // // // // // //                           child: Icon(Icons.person,
// // // // // // // // //                               color: Colors.white),
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                       SizedBox(width: 15),
// // // // // // // // //                       Expanded(
// // // // // // // // //                         child: Column(
// // // // // // // // //                           crossAxisAlignment:
// // // // // // // // //                           CrossAxisAlignment.start,
// // // // // // // // //                           children: [
// // // // // // // // //                             Text(
// // // // // // // // //                               u.name,
// // // // // // // // //                               style: TextStyle(
// // // // // // // // //                                   fontSize: 18,
// // // // // // // // //                                   fontWeight:
// // // // // // // // //                                   FontWeight.bold),
// // // // // // // // //                             ),
// // // // // // // // //                             SizedBox(height: 4),
// // // // // // // // //                             Text(
// // // // // // // // //                               "${u.age} yrs • ${u.city}",
// // // // // // // // //                               style: TextStyle(
// // // // // // // // //                                   color:
// // // // // // // // //                                   Colors.grey.shade600),
// // // // // // // // //                             ),
// // // // // // // // //                           ],
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                     ],
// // // // // // // // //                   ),
// // // // // // // // //
// // // // // // // // //                   SizedBox(height: 15),
// // // // // // // // //                   Divider(),
// // // // // // // // //                   SizedBox(height: 10),
// // // // // // // // //
// // // // // // // // //                   Text(
// // // // // // // // //                     u.bio,
// // // // // // // // //                     style:
// // // // // // // // //                     TextStyle(fontSize: 14),
// // // // // // // // //                   ),
// // // // // // // // //
// // // // // // // // //                   SizedBox(height: 18),
// // // // // // // // //
// // // // // // // // //                   SizedBox(
// // // // // // // // //                     width: double.infinity,
// // // // // // // // //                     height: 45,
// // // // // // // // //                     child: ElevatedButton(
// // // // // // // // //                       style: ElevatedButton.styleFrom(
// // // // // // // // //                         backgroundColor: buttonColor,
// // // // // // // // //                         shape: RoundedRectangleBorder(
// // // // // // // // //                           borderRadius:
// // // // // // // // //                           BorderRadius.circular(12),
// // // // // // // // //                         ),
// // // // // // // // //                       ),
// // // // // // // // //                       onPressed: disable
// // // // // // // // //                           ? null
// // // // // // // // //                           : () {
// // // // // // // // //                         setState(() {
// // // // // // // // //                           interests.add(
// // // // // // // // //                             Interest(
// // // // // // // // //                               from: widget
// // // // // // // // //                                   .currentUser.email,
// // // // // // // // //                               to: u.email,
// // // // // // // // //                               status: 'pending',
// // // // // // // // //                             ),
// // // // // // // // //                           );
// // // // // // // // //                         });
// // // // // // // // //                       },
// // // // // // // // //                       child: Text(
// // // // // // // // //                         buttonText,
// // // // // // // // //                         style: TextStyle(
// // // // // // // // //                             fontSize: 15,
// // // // // // // // //                             color: Colors.white),
// // // // // // // // //                       ),
// // // // // // // // //                     ),
// // // // // // // // //                   ),
// // // // // // // // //                 ],
// // // // // // // // //               ),
// // // // // // // // //             ),
// // // // // // // // //           );
// // // // // // // // //         },
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }
// // // // // // // // // }
// // // // // // // //
// // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // // // // // import 'package:matrimony_app/models/user_model.dart';
// // // // // // // //
// // // // // // // // class MatchesPage extends StatefulWidget {
// // // // // // // //   final User currentUser;
// // // // // // // //   const MatchesPage({super.key, required this.currentUser});
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // // // // // }
// // // // // // // //
// // // // // // // // class _MatchesPageState extends State<MatchesPage> {
// // // // // // // //
// // // // // // // //   List<User> users = [];
// // // // // // // //   List<Map<String, dynamic>> interests = [];
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   void initState() {
// // // // // // // //     super.initState();
// // // // // // // //     loadData();
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// 🔥 Load users + interests from DB
// // // // // // // //   Future<void> loadData() async {
// // // // // // // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // // // // // // //     final interestData = await DatabaseHelper.instance
// // // // // // // //         .getReceivedInterests(widget.currentUser.email);
// // // // // // // //
// // // // // // // //     setState(() {
// // // // // // // //       users = userData.map((e) => User.fromMap(e)).toList();
// // // // // // // //       interests = interestData;
// // // // // // // //     });
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// 🔥 Check already matched
// // // // // // // //   bool isMatched(String email) {
// // // // // // // //     for (var i in interests) {
// // // // // // // //       if (i['status'] == 'approved') {
// // // // // // // //         if (i['sender'] == email || i['receiver'] == email) {
// // // // // // // //           return true;
// // // // // // // //         }
// // // // // // // //       }
// // // // // // // //     }
// // // // // // // //     return false;
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// 🔥 Find interest between users
// // // // // // // //   Map<String, dynamic>? findInterest(String email) {
// // // // // // // //     for (var i in interests) {
// // // // // // // //       if ((i['sender'] == widget.currentUser.email &&
// // // // // // // //           i['receiver'] == email) ||
// // // // // // // //           (i['sender'] == email &&
// // // // // // // //               i['receiver'] == widget.currentUser.email)) {
// // // // // // // //         return i;
// // // // // // // //       }
// // // // // // // //     }
// // // // // // // //     return null;
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   Widget build(BuildContext context) {
// // // // // // // //
// // // // // // // //     final matchList = users.where((u) {
// // // // // // // //
// // // // // // // //       if (u.email == widget.currentUser.email) return false;
// // // // // // // //
// // // // // // // //       if (isMatched(widget.currentUser.email)) return false;
// // // // // // // //       if (isMatched(u.email)) return false;
// // // // // // // //
// // // // // // // //       return true;
// // // // // // // //
// // // // // // // //     }).toList();
// // // // // // // //
// // // // // // // //     return Scaffold(
// // // // // // // //       backgroundColor: Colors.grey.shade100,
// // // // // // // //       appBar: AppBar(
// // // // // // // //         title: Text("Matches"),
// // // // // // // //         backgroundColor: Color(0xFFE91E63),
// // // // // // // //         centerTitle: true,
// // // // // // // //       ),
// // // // // // // //       body: matchList.isEmpty
// // // // // // // //           ? Center(child: Text("No Matches Available"))
// // // // // // // //           : ListView.builder(
// // // // // // // //         padding: EdgeInsets.all(15),
// // // // // // // //         itemCount: matchList.length,
// // // // // // // //         itemBuilder: (context, index) {
// // // // // // // //
// // // // // // // //           final u = matchList[index];
// // // // // // // //
// // // // // // // //           final foundInterest = findInterest(u.email);
// // // // // // // //
// // // // // // // //           String buttonText = "Send Interest";
// // // // // // // //           Color buttonColor = Color(0xFFE91E63);
// // // // // // // //           bool disable = false;
// // // // // // // //
// // // // // // // //           if (foundInterest != null) {
// // // // // // // //             if (foundInterest['status'] == 'pending') {
// // // // // // // //               buttonText = "Pending";
// // // // // // // //               buttonColor = Colors.orange;
// // // // // // // //               disable = true;
// // // // // // // //             }
// // // // // // // //           }
// // // // // // // //
// // // // // // // //           return Card(
// // // // // // // //             elevation: 4,
// // // // // // // //             margin: EdgeInsets.only(bottom: 18),
// // // // // // // //             shape: RoundedRectangleBorder(
// // // // // // // //               borderRadius: BorderRadius.circular(18),
// // // // // // // //             ),
// // // // // // // //             child: Padding(
// // // // // // // //               padding: EdgeInsets.all(16),
// // // // // // // //               child: Column(
// // // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //                 children: [
// // // // // // // //
// // // // // // // //                   Row(
// // // // // // // //                     children: [
// // // // // // // //                       CircleAvatar(
// // // // // // // //                         radius: 28,
// // // // // // // //                         backgroundColor: Color(0xFFE91E63),
// // // // // // // //                         child: Icon(Icons.person, color: Colors.white),
// // // // // // // //                       ),
// // // // // // // //                       SizedBox(width: 15),
// // // // // // // //                       Expanded(
// // // // // // // //                         child: Column(
// // // // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // // //                           children: [
// // // // // // // //                             Text(u.name,
// // // // // // // //                                 style: TextStyle(
// // // // // // // //                                     fontSize: 18,
// // // // // // // //                                     fontWeight: FontWeight.bold)),
// // // // // // // //                             SizedBox(height: 4),
// // // // // // // //                             Text("${u.age} yrs • ${u.city}",
// // // // // // // //                                 style: TextStyle(
// // // // // // // //                                     color: Colors.grey.shade600)),
// // // // // // // //                           ],
// // // // // // // //                         ),
// // // // // // // //                       ),
// // // // // // // //                     ],
// // // // // // // //                   ),
// // // // // // // //
// // // // // // // //                   SizedBox(height: 15),
// // // // // // // //                   Divider(),
// // // // // // // //                   SizedBox(height: 10),
// // // // // // // //
// // // // // // // //                   Text(u.bio),
// // // // // // // //
// // // // // // // //                   SizedBox(height: 18),
// // // // // // // //
// // // // // // // //                   SizedBox(
// // // // // // // //                     width: double.infinity,
// // // // // // // //                     height: 45,
// // // // // // // //                     child: ElevatedButton(
// // // // // // // //                       style: ElevatedButton.styleFrom(
// // // // // // // //                         backgroundColor: buttonColor,
// // // // // // // //                       ),
// // // // // // // //                       onPressed: disable
// // // // // // // //                           ? null
// // // // // // // //                           : () async {
// // // // // // // //
// // // // // // // //                         await DatabaseHelper.instance.sendInterest({
// // // // // // // //                           'sender': widget.currentUser.email,
// // // // // // // //                           'receiver': u.email,
// // // // // // // //                           'status': 'pending',
// // // // // // // //                         });
// // // // // // // //
// // // // // // // //                         loadData(); // 🔥 refresh UI
// // // // // // // //                       },
// // // // // // // //                       child: Text(buttonText,
// // // // // // // //                           style: TextStyle(color: Colors.white)),
// // // // // // // //                     ),
// // // // // // // //                   ),
// // // // // // // //                 ],
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //           );
// // // // // // // //         },
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // // }
// // // // // // //
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // // // // import 'package:matrimony_app/models/user_model.dart';
// // // // // // //
// // // // // // // class MatchesPage extends StatefulWidget {
// // // // // // //   final User currentUser;
// // // // // // //   const MatchesPage({super.key, required this.currentUser});
// // // // // // //
// // // // // // //   @override
// // // // // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // // // // }
// // // // // // //
// // // // // // // class _MatchesPageState extends State<MatchesPage> {
// // // // // // //
// // // // // // //   List<User> users = [];
// // // // // // //   List<Map<String, dynamic>> interests = [];
// // // // // // //
// // // // // // //   @override
// // // // // // //   void initState() {
// // // // // // //     super.initState();
// // // // // // //     loadData();
// // // // // // //   }
// // // // // // //
// // // // // // //   /// ✅ Load users + interests
// // // // // // //   Future<void> loadData() async {
// // // // // // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // // // // // //     final interestData =
// // // // // // //     await DatabaseHelper.instance.getReceivedInterests(widget.currentUser.email);
// // // // // // //
// // // // // // //     if (!mounted) return;
// // // // // // //
// // // // // // //     setState(() {
// // // // // // //       users = userData.map((e) => User.fromMap(e)).toList();
// // // // // // //       interests = interestData;
// // // // // // //     });
// // // // // // //   }
// // // // // // //
// // // // // // //   /// ✅ Check matched
// // // // // // //   bool isMatched(String email) {
// // // // // // //     for (var i in interests) {
// // // // // // //       if (i['status'] == 'approved') {
// // // // // // //         if (i['sender'] == email || i['receiver'] == email) {
// // // // // // //           return true;
// // // // // // //         }
// // // // // // //       }
// // // // // // //     }
// // // // // // //     return false;
// // // // // // //   }
// // // // // // //
// // // // // // //   /// ✅ Find interest
// // // // // // //   Map<String, dynamic>? findInterest(String email) {
// // // // // // //     for (var i in interests) {
// // // // // // //       if ((i['sender'] == widget.currentUser.email &&
// // // // // // //           i['receiver'] == email) ||
// // // // // // //           (i['sender'] == email &&
// // // // // // //               i['receiver'] == widget.currentUser.email)) {
// // // // // // //         return i;
// // // // // // //       }
// // // // // // //     }
// // // // // // //     return null;
// // // // // // //   }
// // // // // // //
// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //
// // // // // // //     final matchList = users.where((u) {
// // // // // // //
// // // // // // //       if (u.email == widget.currentUser.email) return false;
// // // // // // //
// // // // // // //       if (isMatched(widget.currentUser.email)) return false;
// // // // // // //       if (isMatched(u.email)) return false;
// // // // // // //
// // // // // // //       return true;
// // // // // // //
// // // // // // //     }).toList();
// // // // // // //
// // // // // // //     return Scaffold(
// // // // // // //       backgroundColor: Colors.grey.shade100,
// // // // // // //       appBar: AppBar(
// // // // // // //         title: Text("Matches"),
// // // // // // //         backgroundColor: Color(0xFFE91E63),
// // // // // // //         centerTitle: true,
// // // // // // //       ),
// // // // // // //       body: matchList.isEmpty
// // // // // // //           ? Center(child: Text("No Matches Available"))
// // // // // // //           : ListView.builder(
// // // // // // //         padding: EdgeInsets.all(15),
// // // // // // //         itemCount: matchList.length,
// // // // // // //         itemBuilder: (context, index) {
// // // // // // //
// // // // // // //           final u = matchList[index];
// // // // // // //           final foundInterest = findInterest(u.email);
// // // // // // //
// // // // // // //           String buttonText = "Send Interest";
// // // // // // //           Color buttonColor = Color(0xFFE91E63);
// // // // // // //           bool disable = false;
// // // // // // //
// // // // // // //           if (foundInterest != null &&
// // // // // // //               foundInterest['status'] == 'pending') {
// // // // // // //             buttonText = "Pending";
// // // // // // //             buttonColor = Colors.orange;
// // // // // // //             disable = true;
// // // // // // //           }
// // // // // // //
// // // // // // //           return Card(
// // // // // // //             elevation: 4,
// // // // // // //             margin: EdgeInsets.only(bottom: 18),
// // // // // // //             shape: RoundedRectangleBorder(
// // // // // // //               borderRadius: BorderRadius.circular(18),
// // // // // // //             ),
// // // // // // //             child: Padding(
// // // // // // //               padding: EdgeInsets.all(16),
// // // // // // //               child: Column(
// // // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                 children: [
// // // // // // //
// // // // // // //                   Row(
// // // // // // //                     children: [
// // // // // // //                       CircleAvatar(
// // // // // // //                         radius: 28,
// // // // // // //                         backgroundColor: Color(0xFFE91E63),
// // // // // // //                         child: Icon(Icons.person, color: Colors.white),
// // // // // // //                       ),
// // // // // // //                       SizedBox(width: 15),
// // // // // // //                       Expanded(
// // // // // // //                         child: Column(
// // // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // // //                           children: [
// // // // // // //                             Text(u.name,
// // // // // // //                                 style: TextStyle(
// // // // // // //                                     fontSize: 18,
// // // // // // //                                     fontWeight: FontWeight.bold)),
// // // // // // //                             SizedBox(height: 4),
// // // // // // //                             Text("${u.age} yrs • ${u.city}",
// // // // // // //                                 style: TextStyle(
// // // // // // //                                     color: Colors.grey.shade600)),
// // // // // // //                           ],
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                     ],
// // // // // // //                   ),
// // // // // // //
// // // // // // //                   SizedBox(height: 15),
// // // // // // //                   Divider(),
// // // // // // //                   SizedBox(height: 10),
// // // // // // //
// // // // // // //                   Text(u.bio),
// // // // // // //
// // // // // // //                   SizedBox(height: 18),
// // // // // // //
// // // // // // //                   SizedBox(
// // // // // // //                     width: double.infinity,
// // // // // // //                     height: 45,
// // // // // // //                     child: ElevatedButton(
// // // // // // //                       style: ElevatedButton.styleFrom(
// // // // // // //                         backgroundColor: buttonColor,
// // // // // // //                       ),
// // // // // // //                       onPressed: disable
// // // // // // //                           ? null
// // // // // // //                           : () async {
// // // // // // //
// // // // // // //                         await DatabaseHelper.instance.sendInterest({
// // // // // // //                           'sender': widget.currentUser.email,
// // // // // // //                           'receiver': u.email,
// // // // // // //                           'status': 'pending',
// // // // // // //                         });
// // // // // // //
// // // // // // //                         loadData(); // refresh
// // // // // // //                       },
// // // // // // //                       child: Text(buttonText,
// // // // // // //                           style: TextStyle(color: Colors.white)),
// // // // // // //                     ),
// // // // // // //                   ),
// // // // // // //                 ],
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           );
// // // // // // //         },
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }
// // // // // //
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // // // import 'package:matrimony_app/models/user_model.dart';
// // // // // //
// // // // // // class MatchesPage extends StatefulWidget {
// // // // // //   final User currentUser;
// // // // // //   const MatchesPage({super.key, required this.currentUser});
// // // // // //
// // // // // //   @override
// // // // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // // // }
// // // // // //
// // // // // // class _MatchesPageState extends State<MatchesPage> {
// // // // // //
// // // // // //   List<User> users = [];
// // // // // //   List<Map<String, dynamic>> interests = [];
// // // // // //
// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     loadData();
// // // // // //   }
// // // // // //
// // // // // //   /// ✅ Load users + interests
// // // // // //   Future<void> loadData() async {
// // // // // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // // // // //     final interestData =
// // // // // //     await DatabaseHelper.instance.getAllInterests(); // 🔥 IMPORTANT CHANGE
// // // // // //
// // // // // //     if (!mounted) return;
// // // // // //
// // // // // //     setState(() {
// // // // // //       users = userData.map((e) => User.fromMap(e)).toList();
// // // // // //       interests = interestData;
// // // // // //     });
// // // // // //   }
// // // // // //
// // // // // //   /// ✅ Check if CURRENT USER and THIS USER are matched
// // // // // //   bool isMatchedWith(String otherEmail) {
// // // // // //     for (var i in interests) {
// // // // // //       if (i['status'] == 'approved') {
// // // // // //         if ((i['sender'] == widget.currentUser.email &&
// // // // // //             i['receiver'] == otherEmail) ||
// // // // // //             (i['sender'] == otherEmail &&
// // // // // //                 i['receiver'] == widget.currentUser.email)) {
// // // // // //           return true;
// // // // // //         }
// // // // // //       }
// // // // // //     }
// // // // // //     return false;
// // // // // //   }
// // // // // //
// // // // // //   /// ✅ Find interest between 2 users
// // // // // //   Map<String, dynamic>? findInterest(String email) {
// // // // // //     for (var i in interests) {
// // // // // //       if ((i['sender'] == widget.currentUser.email &&
// // // // // //           i['receiver'] == email) ||
// // // // // //           (i['sender'] == email &&
// // // // // //               i['receiver'] == widget.currentUser.email)) {
// // // // // //         return i;
// // // // // //       }
// // // // // //     }
// // // // // //     return null;
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //
// // // // // //     final matchList = users.where((u) {
// // // // // //
// // // // // //       /// ❌ remove self
// // // // // //       if (u.email == widget.currentUser.email) return false;
// // // // // //
// // // // // //       /// ❌ hide if already matched WITH THIS USER ONLY
// // // // // //       if (isMatchedWith(u.email)) return false;
// // // // // //
// // // // // //       return true;
// // // // // //
// // // // // //     }).toList();
// // // // // //
// // // // // //     return Scaffold(
// // // // // //       backgroundColor: Colors.grey.shade100,
// // // // // //       appBar: AppBar(
// // // // // //         title: const Text("Matches"),
// // // // // //         backgroundColor: const Color(0xFFE91E63),
// // // // // //         centerTitle: true,
// // // // // //       ),
// // // // // //       body: matchList.isEmpty
// // // // // //           ? const Center(child: Text("No Matches Available"))
// // // // // //           : ListView.builder(
// // // // // //         padding: const EdgeInsets.all(15),
// // // // // //         itemCount: matchList.length,
// // // // // //         itemBuilder: (context, index) {
// // // // // //
// // // // // //           final u = matchList[index];
// // // // // //           final foundInterest = findInterest(u.email);
// // // // // //
// // // // // //           String buttonText = "Send Interest";
// // // // // //           Color buttonColor = const Color(0xFFE91E63);
// // // // // //           bool disable = false;
// // // // // //
// // // // // //           if (foundInterest != null) {
// // // // // //             if (foundInterest['status'] == 'pending') {
// // // // // //               buttonText = "Pending";
// // // // // //               buttonColor = Colors.orange;
// // // // // //               disable = true;
// // // // // //             } else if (foundInterest['status'] == 'approved') {
// // // // // //               buttonText = "Matched";
// // // // // //               buttonColor = Colors.green;
// // // // // //               disable = true;
// // // // // //             }
// // // // // //           }
// // // // // //
// // // // // //           return Card(
// // // // // //             elevation: 4,
// // // // // //             margin: const EdgeInsets.only(bottom: 18),
// // // // // //             shape: RoundedRectangleBorder(
// // // // // //               borderRadius: BorderRadius.circular(18),
// // // // // //             ),
// // // // // //             child: Padding(
// // // // // //               padding: const EdgeInsets.all(16),
// // // // // //               child: Column(
// // // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                 children: [
// // // // // //
// // // // // //                   Row(
// // // // // //                     children: [
// // // // // //                       const CircleAvatar(
// // // // // //                         radius: 28,
// // // // // //                         backgroundColor: Color(0xFFE91E63),
// // // // // //                         child: Icon(Icons.person, color: Colors.white),
// // // // // //                       ),
// // // // // //                       const SizedBox(width: 15),
// // // // // //                       Expanded(
// // // // // //                         child: Column(
// // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                           children: [
// // // // // //                             Text(u.name,
// // // // // //                                 style: const TextStyle(
// // // // // //                                     fontSize: 18,
// // // // // //                                     fontWeight: FontWeight.bold)),
// // // // // //                             const SizedBox(height: 4),
// // // // // //                             Text("${u.age} yrs • ${u.city}",
// // // // // //                                 style: TextStyle(
// // // // // //                                     color: Colors.grey.shade600)),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //
// // // // // //                   const SizedBox(height: 15),
// // // // // //                   const Divider(),
// // // // // //                   const SizedBox(height: 10),
// // // // // //
// // // // // //                   Text(u.bio),
// // // // // //
// // // // // //                   const SizedBox(height: 18),
// // // // // //
// // // // // //                   SizedBox(
// // // // // //                     width: double.infinity,
// // // // // //                     height: 45,
// // // // // //                     child: ElevatedButton(
// // // // // //                       style: ElevatedButton.styleFrom(
// // // // // //                         backgroundColor: buttonColor,
// // // // // //                       ),
// // // // // //                       onPressed: disable
// // // // // //                           ? null
// // // // // //                           : () async {
// // // // // //
// // // // // //                         await DatabaseHelper.instance.sendInterest({
// // // // // //                           'sender': widget.currentUser.email,
// // // // // //                           'receiver': u.email,
// // // // // //                           'status': 'pending',
// // // // // //                         });
// // // // // //
// // // // // //                         loadData(); // 🔄 refresh
// // // // // //                       },
// // // // // //                       child: Text(buttonText,
// // // // // //                           style: const TextStyle(color: Colors.white)),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),
// // // // // //             ),
// // // // // //           );
// // // // // //         },
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // //
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // // import 'package:matrimony_app/models/user_model.dart';
// // // // //
// // // // // class MatchesPage extends StatefulWidget {
// // // // //   final User currentUser;
// // // // //   const MatchesPage({super.key, required this.currentUser});
// // // // //
// // // // //   @override
// // // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // // }
// // // // //
// // // // // class _MatchesPageState extends State<MatchesPage> {
// // // // //
// // // // //   List<User> users = [];
// // // // //   List<Map<String, dynamic>> interests = [];
// // // // //
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     loadData();
// // // // //   }
// // // // //
// // // // //   /// ✅ Load users + interests
// // // // //   Future<void> loadData() async {
// // // // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // // // //     final interestData =
// // // // //     await DatabaseHelper.instance.getAllInterests();
// // // // //
// // // // //     if (!mounted) return;
// // // // //
// // // // //     setState(() {
// // // // //       users = userData.map((e) => User.fromMap(e)).toList();
// // // // //       interests = interestData;
// // // // //     });
// // // // //   }
// // // // //
// // // // //   /// ✅ Check match between current user & other user
// // // // //   bool isMatchedWith(String otherEmail) {
// // // // //     for (var i in interests) {
// // // // //       if (i['status'] == 'approved') {
// // // // //         if ((i['sender'] == widget.currentUser.email &&
// // // // //             i['receiver'] == otherEmail) ||
// // // // //             (i['sender'] == otherEmail &&
// // // // //                 i['receiver'] == widget.currentUser.email)) {
// // // // //           return true;
// // // // //         }
// // // // //       }
// // // // //     }
// // // // //     return false;
// // // // //   }
// // // // //
// // // // //   /// ✅ Find interest
// // // // //   Map<String, dynamic>? findInterest(String email) {
// // // // //     for (var i in interests) {
// // // // //       if ((i['sender'] == widget.currentUser.email &&
// // // // //           i['receiver'] == email) ||
// // // // //           (i['sender'] == email &&
// // // // //               i['receiver'] == widget.currentUser.email)) {
// // // // //         return i;
// // // // //       }
// // // // //     }
// // // // //     return null;
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //
// // // // //     final matchList = users.where((u) {
// // // // //       if (u.email == widget.currentUser.email) return false;
// // // // //       if (isMatchedWith(u.email)) return false;
// // // // //       return true;
// // // // //     }).toList();
// // // // //
// // // // //     return Scaffold(
// // // // //       backgroundColor: Colors.grey.shade100,
// // // // //       appBar: AppBar(
// // // // //         title: const Text("Matches"),
// // // // //         backgroundColor: const Color(0xFFE91E63),
// // // // //         centerTitle: true,
// // // // //       ),
// // // // //
// // // // //       body: matchList.isEmpty
// // // // //           ? const Center(child: Text("No Matches Available"))
// // // // //           : ListView.builder(
// // // // //         padding: const EdgeInsets.all(15),
// // // // //         itemCount: matchList.length,
// // // // //         itemBuilder: (context, index) {
// // // // //
// // // // //           final u = matchList[index];
// // // // //           final foundInterest = findInterest(u.email);
// // // // //
// // // // //           String buttonText = "Send Interest";
// // // // //           Color buttonColor = const Color(0xFFE91E63);
// // // // //           bool disable = false;
// // // // //
// // // // //           if (foundInterest != null) {
// // // // //             if (foundInterest['status'] == 'pending') {
// // // // //               buttonText = "Pending";
// // // // //               buttonColor = Colors.orange;
// // // // //               disable = true;
// // // // //             } else if (foundInterest['status'] == 'approved') {
// // // // //               buttonText = "Matched";
// // // // //               buttonColor = Colors.green;
// // // // //               disable = true;
// // // // //             }
// // // // //           }
// // // // //
// // // // //           return Card(
// // // // //             elevation: 4,
// // // // //             margin: const EdgeInsets.only(bottom: 18),
// // // // //             shape: RoundedRectangleBorder(
// // // // //               borderRadius: BorderRadius.circular(18),
// // // // //             ),
// // // // //             child: Padding(
// // // // //               padding: const EdgeInsets.all(16),
// // // // //               child: Column(
// // // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                 children: [
// // // // //
// // // // //                   /// 🔥 USER HEADER + ⭐ FAVOURITE
// // // // //                   Row(
// // // // //                     children: [
// // // // //                       const CircleAvatar(
// // // // //                         radius: 28,
// // // // //                         backgroundColor: Color(0xFFE91E63),
// // // // //                         child: Icon(Icons.person, color: Colors.white),
// // // // //                       ),
// // // // //
// // // // //                       const SizedBox(width: 15),
// // // // //
// // // // //                       Expanded(
// // // // //                         child: Column(
// // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                           children: [
// // // // //                             Text(u.name,
// // // // //                                 style: const TextStyle(
// // // // //                                     fontSize: 18,
// // // // //                                     fontWeight: FontWeight.bold)),
// // // // //                             const SizedBox(height: 4),
// // // // //                             Text("${u.age} yrs • ${u.city}",
// // // // //                                 style: TextStyle(
// // // // //                                     color: Colors.grey.shade600)),
// // // // //                           ],
// // // // //                         ),
// // // // //                       ),
// // // // //
// // // // //                       /// ⭐ FAVOURITE BUTTON
// // // // //                       IconButton(
// // // // //                         icon: Icon(
// // // // //                           u.isFavorite == 1
// // // // //                               ? Icons.star
// // // // //                               : Icons.star_border,
// // // // //                           color: Colors.orange,
// // // // //                         ),
// // // // //                         onPressed: () async {
// // // // //
// // // // //                           int newValue =
// // // // //                           u.isFavorite == 1 ? 0 : 1;
// // // // //
// // // // //                           await DatabaseHelper.instance
// // // // //                               .toggleFavourite(u.id!, newValue);
// // // // //
// // // // //                           loadData();
// // // // //                         },
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //
// // // // //                   const SizedBox(height: 15),
// // // // //                   const Divider(),
// // // // //                   const SizedBox(height: 10),
// // // // //
// // // // //                   Text(u.bio),
// // // // //
// // // // //                   const SizedBox(height: 18),
// // // // //
// // // // //                   /// 🔥 INTEREST BUTTON
// // // // //                   SizedBox(
// // // // //                     width: double.infinity,
// // // // //                     height: 45,
// // // // //                     child: ElevatedButton(
// // // // //                       style: ElevatedButton.styleFrom(
// // // // //                         backgroundColor: buttonColor,
// // // // //                       ),
// // // // //                       onPressed: disable
// // // // //                           ? null
// // // // //                           : () async {
// // // // //
// // // // //                         await DatabaseHelper.instance.sendInterest({
// // // // //                           'sender': widget.currentUser.email,
// // // // //                           'receiver': u.email,
// // // // //                           'status': 'pending',
// // // // //                         });
// // // // //
// // // // //                         loadData();
// // // // //                       },
// // // // //                       child: Text(buttonText,
// // // // //                           style: const TextStyle(color: Colors.white)),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           );
// // // // //         },
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // //
// // // // import 'package:flutter/material.dart';
// // // // import 'package:matrimony_app/database/database_helper.dart';
// // // // import 'package:matrimony_app/models/user_model.dart';
// // // //
// // // // class MatchesPage extends StatefulWidget {
// // // //   final User currentUser;
// // // //   const MatchesPage({super.key, required this.currentUser});
// // // //
// // // //   @override
// // // //   State<MatchesPage> createState() => _MatchesPageState();
// // // // }
// // // //
// // // // class _MatchesPageState extends State<MatchesPage> {
// // // //
// // // //   List<User> users = [];
// // // //   List<Map<String, dynamic>> interests = [];
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     loadData();
// // // //   }
// // // //
// // // //   /// ✅ Load users + all interests
// // // //   Future<void> loadData() async {
// // // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // // //     final interestData =
// // // //     await DatabaseHelper.instance.getAllInterests();
// // // //
// // // //     if (!mounted) return;
// // // //
// // // //     setState(() {
// // // //       users = userData.map((e) => User.fromMap(e)).toList();
// // // //       interests = interestData;
// // // //     });
// // // //   }
// // // //
// // // //   /// ✅ Check if ANY user is already matched (approved)
// // // //   bool isUserMatched(String email) {
// // // //     for (var i in interests) {
// // // //       if (i['status'] == 'approved') {
// // // //         if (i['sender'] == email || i['receiver'] == email) {
// // // //           return true;
// // // //         }
// // // //       }
// // // //     }
// // // //     return false;
// // // //   }
// // // //
// // // //   /// ✅ Find interest between 2 users
// // // //   Map<String, dynamic>? findInterest(String email) {
// // // //     for (var i in interests) {
// // // //       if ((i['sender'] == widget.currentUser.email &&
// // // //           i['receiver'] == email) ||
// // // //           (i['sender'] == email &&
// // // //               i['receiver'] == widget.currentUser.email)) {
// // // //         return i;
// // // //       }
// // // //     }
// // // //     return null;
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //
// // // //     final matchList = users.where((u) {
// // // //
// // // //       /// ❌ remove self
// // // //       if (u.email == widget.currentUser.email) return false;
// // // //
// // // //       /// ❌ current user already matched with someone
// // // //       if (isUserMatched(widget.currentUser.email)) return false;
// // // //
// // // //       /// ❌ this user already matched with someone
// // // //       if (isUserMatched(u.email)) return false;
// // // //
// // // //       return true;
// // // //
// // // //     }).toList();
// // // //
// // // //     return Scaffold(
// // // //       backgroundColor: Colors.grey.shade100,
// // // //       appBar: AppBar(
// // // //         title: const Text("Matches"),
// // // //         backgroundColor: const Color(0xFFE91E63),
// // // //         centerTitle: true,
// // // //       ),
// // // //
// // // //       body: matchList.isEmpty
// // // //           ? const Center(child: Text("No Matches Available"))
// // // //           : ListView.builder(
// // // //         padding: const EdgeInsets.all(15),
// // // //         itemCount: matchList.length,
// // // //         itemBuilder: (context, index) {
// // // //
// // // //           final u = matchList[index];
// // // //           final foundInterest = findInterest(u.email);
// // // //
// // // //           String buttonText = "Send Interest";
// // // //           Color buttonColor = const Color(0xFFE91E63);
// // // //           bool disable = false;
// // // //
// // // //           if (foundInterest != null) {
// // // //             if (foundInterest['status'] == 'pending') {
// // // //               buttonText = "Pending";
// // // //               buttonColor = Colors.orange;
// // // //               disable = true;
// // // //             } else if (foundInterest['status'] == 'approved') {
// // // //               buttonText = "Matched";
// // // //               buttonColor = Colors.green;
// // // //               disable = true;
// // // //             }
// // // //           }
// // // //
// // // //           return Card(
// // // //             elevation: 4,
// // // //             margin: const EdgeInsets.only(bottom: 18),
// // // //             shape: RoundedRectangleBorder(
// // // //               borderRadius: BorderRadius.circular(18),
// // // //             ),
// // // //             child: Padding(
// // // //               padding: const EdgeInsets.all(16),
// // // //               child: Column(
// // // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // // //                 children: [
// // // //
// // // //                   /// 🔥 USER HEADER + ⭐ FAVOURITE
// // // //                   Row(
// // // //                     children: [
// // // //                       const CircleAvatar(
// // // //                         radius: 28,
// // // //                         backgroundColor: Color(0xFFE91E63),
// // // //                         child: Icon(Icons.person,
// // // //                             color: Colors.white),
// // // //                       ),
// // // //
// // // //                       const SizedBox(width: 15),
// // // //
// // // //                       Expanded(
// // // //                         child: Column(
// // // //                           crossAxisAlignment:
// // // //                           CrossAxisAlignment.start,
// // // //                           children: [
// // // //                             Text(u.name,
// // // //                                 style: const TextStyle(
// // // //                                     fontSize: 18,
// // // //                                     fontWeight:
// // // //                                     FontWeight.bold)),
// // // //                             const SizedBox(height: 4),
// // // //                             Text(
// // // //                                 "${u.age} yrs • ${u.city}",
// // // //                                 style: TextStyle(
// // // //                                     color: Colors
// // // //                                         .grey.shade600)),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //
// // // //                       /// ⭐ FAVOURITE BUTTON
// // // //                       IconButton(
// // // //                         icon: Icon(
// // // //                           u.isFavorite == 1
// // // //                               ? Icons.star
// // // //                               : Icons.star_border,
// // // //                           color: Colors.orange,
// // // //                         ),
// // // //                         onPressed: () async {
// // // //
// // // //                           int newValue =
// // // //                           u.isFavorite == 1 ? 0 : 1;
// // // //
// // // //                           await DatabaseHelper.instance
// // // //                               .toggleFavourite(
// // // //                               u.id!, newValue);
// // // //
// // // //                           loadData();
// // // //                         },
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //
// // // //                   const SizedBox(height: 15),
// // // //                   const Divider(),
// // // //                   const SizedBox(height: 10),
// // // //
// // // //                   /// BIO
// // // //                   Text(u.bio),
// // // //
// // // //                   const SizedBox(height: 18),
// // // //
// // // //                   /// 🔥 INTEREST BUTTON
// // // //                   SizedBox(
// // // //                     width: double.infinity,
// // // //                     height: 45,
// // // //                     child: ElevatedButton(
// // // //                       style: ElevatedButton.styleFrom(
// // // //                         backgroundColor: buttonColor,
// // // //                       ),
// // // //                       onPressed: disable
// // // //                           ? null
// // // //                           : () async {
// // // //
// // // //                         await DatabaseHelper.instance
// // // //                             .sendInterest({
// // // //                           'sender': widget
// // // //                               .currentUser.email,
// // // //                           'receiver': u.email,
// // // //                           'status': 'pending',
// // // //                         });
// // // //
// // // //                         loadData();
// // // //                       },
// // // //                       child: Text(buttonText,
// // // //                           style: const TextStyle(
// // // //                               color: Colors.white)),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           );
// // // //         },
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:matrimony_app/database/database_helper.dart';
// // // import 'package:matrimony_app/models/user_model.dart';
// // //
// // // class MatchesPage extends StatefulWidget {
// // //   final User currentUser;
// // //   const MatchesPage({super.key, required this.currentUser});
// // //
// // //   @override
// // //   State<MatchesPage> createState() => _MatchesPageState();
// // // }
// // //
// // // class _MatchesPageState extends State<MatchesPage> {
// // //
// // //   List<User> users = [];
// // //   List<Map<String, dynamic>> interests = [];
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     loadData();
// // //   }
// // //
// // //   /// ✅ Load users + all interests
// // //   Future<void> loadData() async {
// // //     final userData = await DatabaseHelper.instance.getAllUsers();
// // //     final interestData =
// // //     await DatabaseHelper.instance.getAllInterests();
// // //
// // //     if (!mounted) return;
// // //
// // //     setState(() {
// // //       users = userData.map((e) => User.fromMap(e)).toList();
// // //       interests = interestData;
// // //     });
// // //   }
// // //
// // //   /// ✅ Check if ANY user is already matched (approved)
// // //   bool isUserMatched(String email) {
// // //     for (var i in interests) {
// // //       if (i['status'] == 'approved') {
// // //         if (i['sender'] == email || i['receiver'] == email) {
// // //           return true;
// // //         }
// // //       }
// // //     }
// // //     return false;
// // //   }
// // //
// // //   /// ✅ Find interest between 2 users
// // //   Map<String, dynamic>? findInterest(String email) {
// // //     for (var i in interests) {
// // //       if ((i['sender'] == widget.currentUser.email &&
// // //           i['receiver'] == email) ||
// // //           (i['sender'] == email &&
// // //               i['receiver'] == widget.currentUser.email)) {
// // //         return i;
// // //       }
// // //     }
// // //     return null;
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //
// // //     final matchList = users.where((u) {
// // //
// // //       /// ❌ remove self
// // //       if (u.email == widget.currentUser.email) return false;
// // //
// // //       /// ❌ current user already matched with someone
// // //       if (isUserMatched(widget.currentUser.email)) return false;
// // //
// // //       /// ❌ this user already matched with someone
// // //       if (isUserMatched(u.email)) return false;
// // //
// // //       return true;
// // //
// // //     }).toList();
// // //
// // //     return Scaffold(
// // //       backgroundColor: Colors.grey.shade100,
// // //       appBar: AppBar(
// // //         title: const Text("Matches"),
// // //         backgroundColor: const Color(0xFFE91E63),
// // //         centerTitle: true,
// // //       ),
// // //
// // //       body: matchList.isEmpty
// // //           ? const Center(child: Text("No Matches Available"))
// // //           : ListView.builder(
// // //         padding: const EdgeInsets.all(15),
// // //         itemCount: matchList.length,
// // //         itemBuilder: (context, index) {
// // //
// // //           final u = matchList[index];
// // //           final foundInterest = findInterest(u.email);
// // //
// // //           String buttonText = "Send Interest";
// // //           Color buttonColor = const Color(0xFFE91E63);
// // //           bool disable = false;
// // //
// // //           if (foundInterest != null) {
// // //             if (foundInterest['status'] == 'pending') {
// // //               buttonText = "Pending";
// // //               buttonColor = Colors.orange;
// // //               disable = true;
// // //             } else if (foundInterest['status'] == 'approved') {
// // //               buttonText = "Matched";
// // //               buttonColor = Colors.green;
// // //               disable = true;
// // //             }
// // //           }
// // //
// // //           return Card(
// // //             elevation: 4,
// // //             margin: const EdgeInsets.only(bottom: 18),
// // //             shape: RoundedRectangleBorder(
// // //               borderRadius: BorderRadius.circular(18),
// // //             ),
// // //             child: Padding(
// // //               padding: const EdgeInsets.all(16),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //
// // //                   /// 🔥 USER HEADER + ⭐ FAVOURITE
// // //                   Row(
// // //                     children: [
// // //                       const CircleAvatar(
// // //                         radius: 28,
// // //                         backgroundColor: Color(0xFFE91E63),
// // //                         child: Icon(Icons.person,
// // //                             color: Colors.white),
// // //                       ),
// // //
// // //                       const SizedBox(width: 15),
// // //
// // //                       Expanded(
// // //                         child: Column(
// // //                           crossAxisAlignment:
// // //                           CrossAxisAlignment.start,
// // //                           children: [
// // //                             Text(u.name,
// // //                                 style: const TextStyle(
// // //                                     fontSize: 18,
// // //                                     fontWeight:
// // //                                     FontWeight.bold)),
// // //                             const SizedBox(height: 4),
// // //                             Text(
// // //                                 "${u.age} yrs • ${u.city}",
// // //                                 style: TextStyle(
// // //                                     color: Colors
// // //                                         .grey.shade600)),
// // //                           ],
// // //                         ),
// // //                       ),
// // //
// // //                       /// ⭐ FAVOURITE BUTTON
// // //                       IconButton(
// // //                         icon: Icon(
// // //                           u.isFavorite == 1
// // //                               ? Icons.star
// // //                               : Icons.star_border,
// // //                           color: Colors.orange,
// // //                         ),
// // //                         onPressed: () async {
// // //
// // //                           int newValue =
// // //                           u.isFavorite == 1 ? 0 : 1;
// // //
// // //                           await DatabaseHelper.instance
// // //                               .toggleFavourite(
// // //                               u.id!, newValue);
// // //
// // //                           loadData();
// // //                         },
// // //                       ),
// // //                     ],
// // //                   ),
// // //
// // //                   const SizedBox(height: 15),
// // //                   const Divider(),
// // //                   const SizedBox(height: 10),
// // //
// // //                   /// BIO
// // //                   Text(u.bio),
// // //
// // //                   const SizedBox(height: 18),
// // //
// // //                   /// 🔥 INTEREST BUTTON
// // //                   SizedBox(
// // //                     width: double.infinity,
// // //                     height: 45,
// // //                     child: ElevatedButton(
// // //                       style: ElevatedButton.styleFrom(
// // //                         backgroundColor: buttonColor,
// // //                       ),
// // //                       onPressed: disable
// // //                           ? null
// // //                           : () async {
// // //
// // //                         await DatabaseHelper.instance
// // //                             .sendInterest({
// // //                           'sender': widget
// // //                               .currentUser.email,
// // //                           'receiver': u.email,
// // //                           'status': 'pending',
// // //                         });
// // //
// // //                         loadData();
// // //                       },
// // //                       child: Text(buttonText,
// // //                           style: const TextStyle(
// // //                               color: Colors.white)),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/database/database_helper.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// //
// // class MatchesPage extends StatefulWidget {
// //   final User currentUser;
// //   const MatchesPage({super.key, required this.currentUser});
// //
// //   @override
// //   State<MatchesPage> createState() => _MatchesPageState();
// // }
// //
// // class _MatchesPageState extends State<MatchesPage> {
// //
// //   List<User> users = [];
// //   List<Map<String, dynamic>> interests = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadData();
// //   }
// //
// //   /// ✅ Load users + all interests
// //   Future<void> loadData() async {
// //     final userData = await DatabaseHelper.instance.getAllUsers();
// //     final interestData =
// //     await DatabaseHelper.instance.getAllInterests();
// //
// //     if (!mounted) return;
// //
// //     setState(() {
// //       users = userData.map((e) => User.fromMap(e)).toList();
// //       interests = interestData;
// //     });
// //   }
// //
// //   /// ✅ Check if ANY user is already matched (approved)
// //   bool isUserMatched(String email) {
// //     for (var i in interests) {
// //       if (i['status'] == 'approved') {
// //         if (i['sender'] == email || i['receiver'] == email) {
// //           return true;
// //         }
// //       }
// //     }
// //     return false;
// //   }
// //
// //   /// ✅ Find interest between 2 users
// //   Map<String, dynamic>? findInterest(String email) {
// //     for (var i in interests) {
// //       if ((i['sender'] == widget.currentUser.email &&
// //           i['receiver'] == email) ||
// //           (i['sender'] == email &&
// //               i['receiver'] == widget.currentUser.email)) {
// //         return i;
// //       }
// //     }
// //     return null;
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final matchList = users.where((u) {
// //
// //       /// ❌ remove self
// //       if (u.email == widget.currentUser.email) return false;
// //
// //       /// ❌ current user already matched with someone
// //       if (isUserMatched(widget.currentUser.email)) return false;
// //
// //       /// ❌ this user already matched with someone
// //       if (isUserMatched(u.email)) return false;
// //
// //       return true;
// //
// //     }).toList();
// //
// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: const Text("Matches"),
// //         backgroundColor: const Color(0xFFE91E63),
// //         centerTitle: true,
// //       ),
// //
// //       body: matchList.isEmpty
// //           ? const Center(child: Text("No Matches Available"))
// //           : ListView.builder(
// //         padding: const EdgeInsets.all(15),
// //         itemCount: matchList.length,
// //         itemBuilder: (context, index) {
// //
// //           final u = matchList[index];
// //           final foundInterest = findInterest(u.email);
// //
// //           String buttonText = "Send Interest";
// //           Color buttonColor = const Color(0xFFE91E63);
// //           bool disable = false;
// //
// //           if (foundInterest != null) {
// //             if (foundInterest['status'] == 'pending') {
// //               buttonText = "Pending";
// //               buttonColor = Colors.orange;
// //               disable = true;
// //             } else if (foundInterest['status'] == 'approved') {
// //               buttonText = "Matched";
// //               buttonColor = Colors.green;
// //               disable = true;
// //             }
// //           }
// //
// //           return Card(
// //             elevation: 4,
// //             margin: const EdgeInsets.only(bottom: 18),
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(18),
// //             ),
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //
// //                   /// 🔥 USER HEADER + ⭐ FAVOURITE
// //                   Row(
// //                     children: [
// //                       const CircleAvatar(
// //                         radius: 28,
// //                         backgroundColor: Color(0xFFE91E63),
// //                         child: Icon(Icons.person,
// //                             color: Colors.white),
// //                       ),
// //
// //                       const SizedBox(width: 15),
// //
// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment:
// //                           CrossAxisAlignment.start,
// //                           children: [
// //                             Text(u.name,
// //                                 style: const TextStyle(
// //                                     fontSize: 18,
// //                                     fontWeight:
// //                                     FontWeight.bold)),
// //                             const SizedBox(height: 4),
// //                             Text(
// //                                 "${u.age} yrs • ${u.city}",
// //                                 style: TextStyle(
// //                                     color: Colors
// //                                         .grey.shade600)),
// //                           ],
// //                         ),
// //                       ),
// //
// //                       /// ⭐ FAVOURITE BUTTON
// //                       IconButton(
// //                         icon: Icon(
// //                           u.isFavorite == 1
// //                               ? Icons.star
// //                               : Icons.star_border,
// //                           color: Colors.orange,
// //                         ),
// //                         onPressed: () async {
// //
// //                           int newValue =
// //                           u.isFavorite == 1 ? 0 : 1;
// //
// //                           await DatabaseHelper.instance
// //                               .toggleFavourite(
// //                               u.id!, newValue);
// //
// //                           loadData();
// //                         },
// //                       ),
// //                     ],
// //                   ),
// //
// //                   const SizedBox(height: 15),
// //                   const Divider(),
// //                   const SizedBox(height: 10),
// //
// //                   /// BIO
// //                   Text(u.bio),
// //
// //                   const SizedBox(height: 18),
// //
// //                   /// 🔥 INTEREST BUTTON
// //                   SizedBox(
// //                     width: double.infinity,
// //                     height: 45,
// //                     child: ElevatedButton(
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: buttonColor,
// //                       ),
// //                       onPressed: disable
// //                           ? null
// //                           : () async {
// //
// //                         await DatabaseHelper.instance
// //                             .sendInterest({
// //                           'sender': widget
// //                               .currentUser.email,
// //                           'receiver': u.email,
// //                           'status': 'pending',
// //                         });
// //
// //                         loadData();
// //                       },
// //                       child: Text(buttonText,
// //                           style: const TextStyle(
// //                               color: Colors.white)),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/database/database_helper.dart';
// import 'package:matrimony_app/models/user_model.dart';
//
// class MatchesPage extends StatefulWidget {
//   final User currentUser;
//   const MatchesPage({super.key, required this.currentUser});
//
//   @override
//   State<MatchesPage> createState() => _MatchesPageState();
// }
//
// class _MatchesPageState extends State<MatchesPage> {
//
//   List<User> users = [];
//   List<Map<String, dynamic>> interests = [];
//   List<String> favouriteEmails = []; // ⭐ NEW
//
//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }
//
//   /// ✅ Load users + interests + favourites
//   Future<void> loadData() async {
//     final userData = await DatabaseHelper.instance.getAllUsers();
//     final interestData =
//     await DatabaseHelper.instance.getAllInterests();
//
//     final favData = await DatabaseHelper.instance
//         .getFavouriteUsers(widget.currentUser.email);
//
//     if (!mounted) return;
//
//     setState(() {
//       users = userData.map((e) => User.fromMap(e)).toList();
//       interests = interestData;
//
//       favouriteEmails =
//           favData.map((e) => e['email'].toString()).toList();
//     });
//   }
//
//   /// ✅ Check matched
//   bool isUserMatched(String email) {
//     for (var i in interests) {
//       if (i['status'] == 'approved') {
//         if (i['sender'] == email || i['receiver'] == email) {
//           return true;
//         }
//       }
//     }
//     return false;
//   }
//
//   /// ✅ Find interest
//   Map<String, dynamic>? findInterest(String email) {
//     for (var i in interests) {
//       if ((i['sender'] == widget.currentUser.email &&
//           i['receiver'] == email) ||
//           (i['sender'] == email &&
//               i['receiver'] == widget.currentUser.email)) {
//         return i;
//       }
//     }
//     return null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final matchList = users.where((u) {
//       if (u.email == widget.currentUser.email) return false;
//       if (isUserMatched(widget.currentUser.email)) return false;
//       if (isUserMatched(u.email)) return false;
//       return true;
//     }).toList();
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text("Matches"),
//         backgroundColor: const Color(0xFFE91E63),
//         centerTitle: true,
//       ),
//
//       body: matchList.isEmpty
//           ? const Center(child: Text("No Matches Available"))
//           : ListView.builder(
//         padding: const EdgeInsets.all(15),
//         itemCount: matchList.length,
//         itemBuilder: (context, index) {
//
//           final u = matchList[index];
//           final foundInterest = findInterest(u.email);
//
//           bool isFav = favouriteEmails.contains(u.email);
//
//           String buttonText = "Send Interest";
//           Color buttonColor = const Color(0xFFE91E63);
//           bool disable = false;
//
//           if (foundInterest != null) {
//             if (foundInterest['status'] == 'pending') {
//               buttonText = "Pending";
//               buttonColor = Colors.orange;
//               disable = true;
//             } else if (foundInterest['status'] == 'approved') {
//               buttonText = "Matched";
//               buttonColor = Colors.green;
//               disable = true;
//             }
//           }
//
//           return Card(
//             elevation: 4,
//             margin: const EdgeInsets.only(bottom: 18),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(18),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   /// 🔥 HEADER + FAV
//                   Row(
//                     children: [
//                       const CircleAvatar(
//                         radius: 28,
//                         backgroundColor: Color(0xFFE91E63),
//                         child: Icon(Icons.person,
//                             color: Colors.white),
//                       ),
//
//                       const SizedBox(width: 15),
//
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                           children: [
//                             Text(u.name,
//                                 style: const TextStyle(
//                                     fontSize: 18,
//                                     fontWeight:
//                                     FontWeight.bold)),
//                             const SizedBox(height: 4),
//                             Text(
//                                 "${u.age} yrs • ${u.city}",
//                                 style: TextStyle(
//                                     color: Colors
//                                         .grey.shade600)),
//                           ],
//                         ),
//                       ),
//
//                       /// ⭐ FAV BUTTON
//                       IconButton(
//                         icon: Icon(
//                           isFav
//                               ? Icons.star
//                               : Icons.star_border,
//                           color: Colors.orange,
//                         ),
//                         onPressed: () async {
//
//                           /// 🔥 instant UI change
//                           setState(() {
//                             if (isFav) {
//                               favouriteEmails.remove(u.email);
//                             } else {
//                               favouriteEmails.add(u.email);
//                             }
//                           });
//
//                           /// 🔥 DB update
//                           if (isFav) {
//                             await DatabaseHelper.instance
//                                 .removeFavourite(
//                                 widget.currentUser.email,
//                                 u.email);
//                           } else {
//                             await DatabaseHelper.instance
//                                 .addFavourite(
//                                 widget.currentUser.email,
//                                 u.email);
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 15),
//                   const Divider(),
//                   const SizedBox(height: 10),
//
//                   /// BIO
//                   Text(u.bio),
//
//                   const SizedBox(height: 18),
//
//                   /// 🔥 INTEREST BUTTON
//                   SizedBox(
//                     width: double.infinity,
//                     height: 45,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: buttonColor,
//                       ),
//                       onPressed: disable
//                           ? null
//                           : () async {
//
//                         await DatabaseHelper.instance
//                             .sendInterest({
//                           'sender':
//                           widget.currentUser.email,
//                           'receiver': u.email,
//                           'status': 'pending',
//                         });
//
//                         loadData();
//                       },
//                       child: Text(buttonText,
//                           style: const TextStyle(
//                               color: Colors.white)),
//                     ),
//                   ),
//                 ],
//               ),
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

class MatchesPage extends StatefulWidget {
  final User currentUser;

  const MatchesPage({super.key, required this.currentUser});

  @override
  State<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends State<MatchesPage> {

  List<User> users = [];
  List<Map<String, dynamic>> interests = [];
  List<String> favouriteEmails = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// ✅ Load all data
  Future<void> loadData() async {

    final userData = await DatabaseHelper.instance.getAllUsers();
    final interestData =
    await DatabaseHelper.instance.getAllInterests();

    final favData = await DatabaseHelper.instance
        .getFavouriteUsers(widget.currentUser.email);

    if (!mounted) return;

    setState(() {
      users = userData.map((e) => User.fromMap(e)).toList();
      interests = interestData;

      favouriteEmails =
          favData.map((e) => e['email'].toString()).toList();
    });
  }

  /// ✅ Check matched
  bool isUserMatched(String email) {
    for (var i in interests) {
      if (i['status'] == 'approved') {
        if (i['sender'] == email || i['receiver'] == email) {
          return true;
        }
      }
    }
    return false;
  }

  /// ✅ Find interest
  Map<String, dynamic>? findInterest(String email) {
    for (var i in interests) {
      if ((i['sender'] == widget.currentUser.email &&
          i['receiver'] == email) ||
          (i['sender'] == email &&
              i['receiver'] == widget.currentUser.email)) {
        return i;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {

    final matchList = users.where((u) {

      if (u.email == widget.currentUser.email) return false;

      if (isUserMatched(widget.currentUser.email)) return false;

      if (isUserMatched(u.email)) return false;

      return true;

    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Matches"),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
      ),

      body: matchList.isEmpty
          ? const Center(child: Text("No Matches Available"))
          : ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: matchList.length,
        itemBuilder: (context, index) {

          final u = matchList[index];
          final foundInterest = findInterest(u.email);

          bool isFav = favouriteEmails.contains(u.email);

          String buttonText = "Send Interest";
          Color buttonColor = const Color(0xFFE91E63);
          bool disable = false;

          if (foundInterest != null) {
            if (foundInterest['status'] == 'pending') {
              buttonText = "Pending";
              buttonColor = Colors.orange;
              disable = true;
            } else if (foundInterest['status'] == 'approved') {
              buttonText = "Matched";
              buttonColor = Colors.green;
              disable = true;
            }
          }

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  /// 🔥 HEADER + FAV BUTTON
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor:
                        Color(0xFFE91E63),
                        child: Icon(Icons.person,
                            color: Colors.white),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              u.name,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${u.age} yrs • ${u.city}",
                              style: TextStyle(
                                  color: Colors
                                      .grey.shade600),
                            ),
                          ],
                        ),
                      ),

                      /// ⭐ ANIMATED STAR
                      IconButton(
                        onPressed: () async {

                          /// 🔥 instant UI update
                          setState(() {
                            if (isFav) {
                              favouriteEmails
                                  .remove(u.email);
                            } else {
                              favouriteEmails
                                  .add(u.email);
                            }
                          });

                          /// 🔥 DB update
                          if (isFav) {
                            await DatabaseHelper
                                .instance
                                .removeFavourite(
                                widget.currentUser.email,
                                u.email);
                          } else {
                            await DatabaseHelper
                                .instance
                                .addFavourite(
                                widget.currentUser.email,
                                u.email);
                          }

                          /// 🔥 reload (important)
                          loadData();
                        },
                        icon: AnimatedSwitcher(
                          duration:
                          const Duration(milliseconds: 300),
                          child: Icon(
                            isFav
                                ? Icons.star
                                : Icons.star_border,
                            key: ValueKey(isFav),
                            color: Colors.orange,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                  const Divider(),
                  const SizedBox(height: 10),

                  /// BIO
                  Text(u.bio),

                  const SizedBox(height: 18),

                  /// 🔥 INTEREST BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                      ),
                      onPressed: disable
                          ? null
                          : () async {

                        await DatabaseHelper
                            .instance
                            .sendInterest({
                          'sender': widget
                              .currentUser.email,
                          'receiver': u.email,
                          'status': 'pending',
                        });

                        loadData();
                      },
                      child: Text(
                        buttonText,
                        style: const TextStyle(
                            color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}