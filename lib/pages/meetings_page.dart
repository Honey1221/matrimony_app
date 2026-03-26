// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/meeting_model.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// //
// // class MeetingsPage extends StatelessWidget {
// //   final User currentUser;
// //
// //   const MeetingsPage({super.key, required this.currentUser});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final myMeetings = meetings
// //         .where((m) =>
// //     m.userA == currentUser.email ||
// //         m.userB == currentUser.email)
// //         .toList();
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("My Meetings"),
// //         backgroundColor: Colors.pink,
// //         centerTitle: true,
// //       ),
// //
// //       body: myMeetings.isEmpty
// //           ? Center(
// //         child: Text(
// //           "No Meetings Scheduled",
// //           style: TextStyle(fontSize: 18),
// //         ),
// //       )
// //           : ListView.builder(
// //         itemCount: myMeetings.length,
// //         itemBuilder: (context, index) {
// //
// //           final m = myMeetings[index];
// //
// //           Color statusColor;
// //           String statusText = m.status.toUpperCase();
// //
// //           if (m.status == "completed") {
// //             statusColor = Colors.green;
// //           } else if (m.status == "cancelled") {
// //             statusColor = Colors.red;
// //             if (m.cancelReason != null) {
// //               statusText += " (${m.cancelReason})";
// //             }
// //           } else {
// //             statusColor = Colors.orange;
// //           }
// //
// //           return Card(
// //             margin: EdgeInsets.symmetric(
// //                 horizontal: 16, vertical: 8),
// //             elevation: 4,
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(15),
// //             ),
// //             child: Padding(
// //               padding: EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //                 children: [
// //                   /// Center Love Row
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Expanded(
// //                         child: Text(
// //                           m.userA,
// //                           textAlign: TextAlign.right,
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //
// //                       SizedBox(width: 12),
// //
// //                       CircleAvatar(
// //                         radius: 22,
// //                         backgroundColor: Colors.pink,
// //                         child: Icon(
// //                           Icons.favorite,
// //                           color: Colors.white,
// //                           size: 24,
// //                         ),
// //                       ),
// //
// //                       SizedBox(width: 12),
// //
// //                       Expanded(
// //                         child: Text(
// //                           m.userB,
// //                           textAlign: TextAlign.left,
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   SizedBox(height: 18),
// //
// //                   /// Heading
// //                   Text(
// //                     "A Beautiful Beginning Awaits 💕",
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.pink,
// //                     ),
// //                   ),
// //
// //                   SizedBox(height: 12),
// //
// //                   Text(
// //                     "📅 Meeting Date: ${m.dateTime.day}/${m.dateTime.month}/${m.dateTime.year}",
// //                     style: TextStyle(fontSize: 14),
// //                   ),
// //
// //                   SizedBox(height: 6),
// //
// //                   Text(
// //                     "⏰ Time: ${m.dateTime.hour.toString().padLeft(2, '0')}:${m.dateTime.minute.toString().padLeft(2, '0')}",
// //                     style: TextStyle(fontSize: 14),
// //                   ),
// //
// //                   SizedBox(height: 6),
// //
// //                   Text(
// //                     "📍 City: ${m.city}",
// //                     style: TextStyle(fontSize: 14),
// //                   ),
// //
// //                   SizedBox(height: 6),
// //
// //                   Text(
// //                     "🏢 Venue: ${m.venue}",
// //                     style: TextStyle(fontSize: 14),
// //                   ),
// //
// //                   SizedBox(height: 14),
// //
// //                   Divider(),
// //
// //                   SizedBox(height: 8),
// //
// //                   Text(
// //                     "Wishing you both a joyful and meaningful meeting",
// //                     style: TextStyle(
// //                       fontSize: 13,
// //                       fontStyle: FontStyle.italic,
// //                       color: Colors.grey,
// //                     ),
// //                   ),
// //
// //                   SizedBox(height: 16),
// //
// //                   /// Status Badge Right Side
// //                   Row(
// //                     mainAxisAlignment:
// //                     MainAxisAlignment.end,
// //                     children: [
// //                       Container(
// //                         padding:
// //                         EdgeInsets.symmetric(
// //                             horizontal: 12,
// //                             vertical: 6),
// //                         decoration:
// //                         BoxDecoration(
// //                           color: statusColor
// //                               .withOpacity(0.2),
// //                           borderRadius:
// //                           BorderRadius.circular(
// //                               12),
// //                         ),
// //                         child: Text(
// //                           statusText,
// //                           style: TextStyle(
// //                             color: statusColor,
// //                             fontWeight:
// //                             FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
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
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/meeting_model.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// //
// // class MeetingsPage extends StatelessWidget {
// //   final User currentUser;
// //
// //   const MeetingsPage({super.key, required this.currentUser});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final myMeetings = meetings
// //         .where((m) =>
// //     m.userA == currentUser.email ||
// //         m.userB == currentUser.email)
// //         .toList();
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("My Meetings"),
// //         backgroundColor: Colors.pink,
// //         centerTitle: true,
// //       ),
// //
// //       body: myMeetings.isEmpty
// //           ? const Center(
// //         child: Text(
// //           "No Meetings Scheduled",
// //           style: TextStyle(fontSize: 18),
// //         ),
// //       )
// //           : ListView.builder(
// //         itemCount: myMeetings.length,
// //         itemBuilder: (context, index) {
// //
// //           final m = myMeetings[index];
// //
// //           Color statusColor;
// //           String statusText = m.status.toUpperCase();
// //
// //           if (m.status == "completed") {
// //             statusColor = Colors.green;
// //           } else if (m.status == "cancelled") {
// //             statusColor = Colors.red;
// //             if (m.cancelReason != null) {
// //               statusText += " (${m.cancelReason})";
// //             }
// //           } else {
// //             statusColor = Colors.orange;
// //           }
// //
// //           final date = "${m.dateTime.day}/${m.dateTime.month}/${m.dateTime.year}";
// //           final time =
// //               "${m.dateTime.hour.toString().padLeft(2, '0')}:${m.dateTime.minute.toString().padLeft(2, '0')}";
// //
// //           return Card(
// //             margin: const EdgeInsets.symmetric(
// //                 horizontal: 16, vertical: 8),
// //             elevation: 4,
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(15),
// //             ),
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment:
// //                 CrossAxisAlignment.start,
// //                 children: [
// //
// //                   /// Center Love Row
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Expanded(
// //                         child: Text(
// //                           m.userA,
// //                           textAlign: TextAlign.right,
// //                           style: const TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //
// //                       const SizedBox(width: 12),
// //
// //                       const CircleAvatar(
// //                         radius: 22,
// //                         backgroundColor: Colors.pink,
// //                         child: Icon(
// //                           Icons.favorite,
// //                           color: Colors.white,
// //                           size: 24,
// //                         ),
// //                       ),
// //
// //                       const SizedBox(width: 12),
// //
// //                       Expanded(
// //                         child: Text(
// //                           m.userB,
// //                           textAlign: TextAlign.left,
// //                           style: const TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   const SizedBox(height: 18),
// //
// //                   /// Heading
// //                   const Text(
// //                     "A Beautiful Beginning Awaits 💕",
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.pink,
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 12),
// //
// //                   Text(
// //                     "📅 Meeting Date: $date",
// //                     style: const TextStyle(fontSize: 14),
// //                   ),
// //
// //                   const SizedBox(height: 6),
// //
// //                   Text(
// //                     "⏰ Time: $time",
// //                     style: const TextStyle(fontSize: 14),
// //                   ),
// //
// //                   const SizedBox(height: 6),
// //
// //                   Text(
// //                     "📍 City: ${m.city}",
// //                     style: const TextStyle(fontSize: 14),
// //                   ),
// //
// //                   const SizedBox(height: 6),
// //
// //                   Text(
// //                     "🏢 Venue: ${m.venue}",
// //                     style: const TextStyle(fontSize: 14),
// //                   ),
// //
// //                   const SizedBox(height: 14),
// //
// //                   const Divider(),
// //
// //                   const SizedBox(height: 8),
// //
// //                   const Text(
// //                     "Wishing you both a joyful and meaningful meeting",
// //                     style: TextStyle(
// //                       fontSize: 13,
// //                       fontStyle: FontStyle.italic,
// //                       color: Colors.grey,
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 16),
// //
// //                   /// Status Badge Right Side
// //                   Row(
// //                     mainAxisAlignment:
// //                     MainAxisAlignment.end,
// //                     children: [
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 12,
// //                             vertical: 6),
// //                         decoration: BoxDecoration(
// //                           color: statusColor.withOpacity(0.2),
// //                           borderRadius:
// //                           BorderRadius.circular(12),
// //                         ),
// //                         child: Text(
// //                           statusText,
// //                           style: TextStyle(
// //                             color: statusColor,
// //                             fontWeight:
// //                             FontWeight.bold,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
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
// import 'package:matrimony_app/models/meeting_model.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/database/database_helper.dart';
//
// class MeetingsPage extends StatefulWidget {
//   final User currentUser;
//
//   const MeetingsPage({super.key, required this.currentUser});
//
//   @override
//   State<MeetingsPage> createState() => _MeetingsPageState();
// }
//
// class _MeetingsPageState extends State<MeetingsPage> {
//
//   List<Meeting> myMeetings = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadMeetings();
//   }
//
//   /// 🔥 Load meetings from DB
//   Future<void> loadMeetings() async {
//
//     final data = await DatabaseHelper.instance.getMeetings();
//
//     final filtered = data
//         .map((e) => Meeting.fromMap(e))
//         .where((m) =>
//     m.userA == widget.currentUser.email ||
//         m.userB == widget.currentUser.email)
//         .toList();
//
//     setState(() {
//       myMeetings = filtered;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Meetings"),
//         backgroundColor: Colors.pink,
//         centerTitle: true,
//       ),
//
//       body: myMeetings.isEmpty
//           ? const Center(
//         child: Text(
//           "No Meetings Scheduled",
//           style: TextStyle(fontSize: 18),
//         ),
//       )
//           : ListView.builder(
//         itemCount: myMeetings.length,
//         itemBuilder: (context, index) {
//
//           final m = myMeetings[index];
//
//           Color statusColor;
//           String statusText = m.status.toUpperCase();
//
//           if (m.status == "completed") {
//             statusColor = Colors.green;
//           } else if (m.status == "cancelled") {
//             statusColor = Colors.red;
//             if (m.cancelReason != null) {
//               statusText += " (${m.cancelReason})";
//             }
//           } else {
//             statusColor = Colors.orange;
//           }
//
//           final date = "${m.dateTime.day}/${m.dateTime.month}/${m.dateTime.year}";
//           final time =
//               "${m.dateTime.hour.toString().padLeft(2, '0')}:${m.dateTime.minute.toString().padLeft(2, '0')}";
//
//           return Card(
//             margin: const EdgeInsets.symmetric(
//                 horizontal: 16, vertical: 8),
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           m.userA,
//                           textAlign: TextAlign.right,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(width: 12),
//
//                       const CircleAvatar(
//                         radius: 22,
//                         backgroundColor: Colors.pink,
//                         child: Icon(
//                           Icons.favorite,
//                           color: Colors.white,
//                           size: 24,
//                         ),
//                       ),
//
//                       const SizedBox(width: 12),
//
//                       Expanded(
//                         child: Text(
//                           m.userB,
//                           textAlign: TextAlign.left,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 18),
//
//                   const Text(
//                     "A Beautiful Beginning Awaits 💕",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.pink,
//                     ),
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   Text(
//                     "📅 Meeting Date: $date",
//                     style: const TextStyle(fontSize: 14),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Text(
//                     "⏰ Time: $time",
//                     style: const TextStyle(fontSize: 14),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Text(
//                     "📍 City: ${m.city}",
//                     style: const TextStyle(fontSize: 14),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Text(
//                     "🏢 Venue: ${m.venue}",
//                     style: const TextStyle(fontSize: 14),
//                   ),
//
//                   const SizedBox(height: 14),
//
//                   const Divider(),
//
//                   const SizedBox(height: 8),
//
//                   const Text(
//                     "Wishing you both a joyful and meaningful meeting",
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontStyle: FontStyle.italic,
//                       color: Colors.grey,
//                     ),
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   Row(
//                     mainAxisAlignment:
//                     MainAxisAlignment.end,
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6),
//                         decoration: BoxDecoration(
//                           color: statusColor.withOpacity(0.2),
//                           borderRadius:
//                           BorderRadius.circular(12),
//                         ),
//                         child: Text(
//                           statusText,
//                           style: TextStyle(
//                             color: statusColor,
//                             fontWeight:
//                             FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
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
import 'package:matrimony_app/models/meeting_model.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/database/database_helper.dart';

class MeetingsPage extends StatefulWidget {
  final User currentUser;

  const MeetingsPage({super.key, required this.currentUser});

  @override
  State<MeetingsPage> createState() => _MeetingsPageState();
}

class _MeetingsPageState extends State<MeetingsPage> {

  List<Meeting> myMeetings = [];

  @override
  void initState() {
    super.initState();
    loadMeetings();
  }

  /// 🔥 Load meetings from DB
  Future<void> loadMeetings() async {
    try {
      final data = await DatabaseHelper.instance
          .getMeetings(widget.currentUser.email);

      setState(() {
        myMeetings =
            data.map((e) => Meeting.fromMap(e)).toList();
      });
    } catch (e) {
      print("Error loading meetings: $e");
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Meetings"),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),

      body: myMeetings.isEmpty
          ? const Center(
        child: Text(
          "No Meetings Scheduled",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: myMeetings.length,
        itemBuilder: (context, index) {

          final m = myMeetings[index];

          Color statusColor;
          String statusText = (m.status ?? "pending").toUpperCase();

          if (m.status == "completed") {
            statusColor = Colors.green;
          } else if (m.status == "cancelled") {
            statusColor = Colors.red;
            if (m.cancelReason != null && m.cancelReason!.isNotEmpty) {
              statusText += " (${m.cancelReason})";
            }
          } else {
            statusColor = Colors.orange;
          }

          final date =
              "${m.dateTime.day}/${m.dateTime.month}/${m.dateTime.year}";
          final time =
              "${m.dateTime.hour.toString().padLeft(2, '0')}:${m.dateTime.minute.toString().padLeft(2, '0')}";

          return Card(
            margin: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 8),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  /// USERS ROW
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          m.userA,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.pink,
                        child: Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          m.userB,
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    "A Beautiful Beginning Awaits 💕",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "📅 Meeting Date: $date",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "⏰ Time: $time",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "📍 City: ${m.city}",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "🏢 Venue: ${m.venue}",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 14),

                  const Divider(),

                  const SizedBox(height: 8),

                  const Text(
                    "Wishing you both a joyful and meaningful meeting",
                    style: TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// STATUS BADGE
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.end,
                    children: [
                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6),
                        decoration:
                        BoxDecoration(
                          color: statusColor
                              .withOpacity(0.2),
                          borderRadius:
                          BorderRadius.circular(
                              12),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight:
                            FontWeight.bold,
                          ),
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
    );
  }
}