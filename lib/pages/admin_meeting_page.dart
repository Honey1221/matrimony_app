// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/interest_model.dart';
// // import 'package:matrimony_app/models/meeting_model.dart';
// //
// // class AdminMeetingPage extends StatefulWidget {
// //   final Interest interest;
// //   const AdminMeetingPage({super.key, required this.interest});
// //
// //   @override
// //   State<AdminMeetingPage> createState() => _AdminMeetingPageState();
// // }
// //
// // class _AdminMeetingPageState extends State<AdminMeetingPage> {
// //
// //   DateTime? selectedDate;
// //   TimeOfDay? selectedTime;
// //
// //   final cityController = TextEditingController();
// //   final venueController = TextEditingController();
// //
// //   Meeting? existingMeeting;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     // Check if meeting already exists
// //     for (var m in meetings) {
// //       if (m.userA == widget.interest.from &&
// //           m.userB == widget.interest.to) {
// //         existingMeeting = m;
// //         selectedDate = m.dateTime;
// //         selectedTime = TimeOfDay.fromDateTime(m.dateTime);
// //         cityController.text = m.city;
// //         venueController.text = m.venue;
// //         break;
// //       }
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     cityController.dispose();
// //     venueController.dispose();
// //     super.dispose();
// //   }
// //
// //   void pickDate() async {
// //     final picked = await showDatePicker(
// //       context: context,
// //       firstDate: DateTime.now(),
// //       lastDate: DateTime(2030),
// //       initialDate: selectedDate ?? DateTime.now(),
// //     );
// //
// //     if (picked != null) {
// //       setState(() {
// //         selectedDate = picked;
// //       });
// //     }
// //   }
// //
// //   void pickTime() async {
// //     final picked = await showTimePicker(
// //       context: context,
// //       initialTime: selectedTime ?? TimeOfDay.now(),
// //     );
// //
// //     if (picked != null) {
// //       setState(() {
// //         selectedTime = picked;
// //       });
// //     }
// //   }
// //
// //   void saveMeeting() {
// //
// //     if (selectedDate == null || selectedTime == null) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Please pick date and time")),
// //       );
// //       return;
// //     }
// //
// //     if (cityController.text.isEmpty || venueController.text.isEmpty) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Please enter city and venue")),
// //       );
// //       return;
// //     }
// //
// //     final dt = DateTime(
// //       selectedDate!.year,
// //       selectedDate!.month,
// //       selectedDate!.day,
// //       selectedTime!.hour,
// //       selectedTime!.minute,
// //     );
// //
// //     if (existingMeeting == null) {
// //       meetings.add(Meeting(
// //         userA: widget.interest.from,
// //         userB: widget.interest.to,
// //         dateTime: dt,
// //         city: cityController.text,
// //         venue: venueController.text,
// //       ));
// //     } else {
// //       existingMeeting!.dateTime = dt;
// //       existingMeeting!.city = cityController.text;
// //       existingMeeting!.venue = venueController.text;
// //     }
// //
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(existingMeeting == null
// //             ? "Meeting scheduled successfully"
// //             : "Meeting updated successfully"),
// //       ),
// //     );
// //
// //     Navigator.pop(context);
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: Text("Schedule Meeting"),
// //         centerTitle: true,
// //         backgroundColor: Color(0xFFE91E63),
// //       ),
// //       body: SingleChildScrollView(
// //         padding: EdgeInsets.all(20),
// //         child: Card(
// //           elevation: 6,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(20),
// //           ),
// //           child: Padding(
// //             padding: EdgeInsets.all(20),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //
// //                 /// EMAIL HEADER SECTION
// //                 Row(
// //                   children: [
// //
// //                     /// Heart Circle
// //                     CircleAvatar(
// //                       radius: 24,
// //                       backgroundColor: Color(0xFFE91E63),
// //                       child: Icon(
// //                         Icons.favorite,
// //                         color: Colors.white,
// //                         size: 28,
// //                       ),
// //                     ),
// //
// //                     SizedBox(width: 15),
// //
// //                     /// Emails with heart between
// //                     Expanded(
// //                       child: Text(
// //                         "${widget.interest.from} ❤ ${widget.interest.to}",
// //                         style: TextStyle(
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //
// //                 SizedBox(height: 30),
// //
// //                 /// City
// //                 TextField(
// //                   controller: cityController,
// //                   decoration: InputDecoration(
// //                     labelText: "City",
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 15),
// //
// //                 /// Venue
// //                 TextField(
// //                   controller: venueController,
// //                   decoration: InputDecoration(
// //                     labelText: "Venue",
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 25),
// //
// //                 /// DATE & TIME SIDE BY SIDE
// //                 Row(
// //                   children: [
// //
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         onPressed: pickDate,
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: Color(0xFFE91E63),
// //                           foregroundColor: Colors.white,
// //                           padding: EdgeInsets.symmetric(vertical: 14),
// //                           shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                         ),
// //                         child: Text(
// //                           selectedDate == null
// //                               ? "Pick Date"
// //                               : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
// //                         ),
// //                       ),
// //                     ),
// //
// //                     SizedBox(width: 15),
// //
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         onPressed: pickTime,
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: Color(0xFFE91E63),
// //                           foregroundColor: Colors.white,
// //                           padding: EdgeInsets.symmetric(vertical: 14),
// //                           shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                         ),
// //                         child: Text(
// //                           selectedTime == null
// //                               ? "Pick Time"
// //                               : "${selectedTime!.hour.toString().padLeft(2,'0')} : ${selectedTime!.minute.toString().padLeft(2,'0')}",
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //
// //                 SizedBox(height: 30),
// //
// //                 /// Confirm / Update Button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton.icon(
// //                     onPressed: saveMeeting,
// //                     icon: Icon(existingMeeting == null
// //                         ? Icons.check_circle
// //                         : Icons.update),
// //                     label: Text(
// //                       existingMeeting == null
// //                           ? "Confirm Meeting"
// //                           : "Update Meeting",
// //                       style: TextStyle(fontSize: 16),
// //                     ),
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: existingMeeting == null
// //                           ? Colors.green
// //                           : Colors.orange,
// //                       foregroundColor: Colors.white,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(12),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/database/database_helper.dart';
//
// class AdminMeetingPage extends StatefulWidget {
//   final Map<String, dynamic> interest;
//   const AdminMeetingPage({super.key, required this.interest});
//
//   @override
//   State<AdminMeetingPage> createState() => _AdminMeetingPageState();
// }
//
// class _AdminMeetingPageState extends State<AdminMeetingPage> {
//
//   DateTime? selectedDate;
//   TimeOfDay? selectedTime;
//
//   final cityController = TextEditingController();
//   final venueController = TextEditingController();
//
//   Map<String, dynamic>? existingMeeting;
//
//   @override
//   void initState() {
//     super.initState();
//     loadExistingMeeting();
//   }
//
//   /// 🔥 Load existing meeting from DB
//   Future<void> loadExistingMeeting() async {
//     final data = await DatabaseHelper.instance
//         .getMeetings(widget.interest['sender']);
//
//     for (var m in data) {
//       if ((m['user1'] == widget.interest['sender'] &&
//           m['user2'] == widget.interest['receiver']) ||
//           (m['user1'] == widget.interest['receiver'] &&
//               m['user2'] == widget.interest['sender'])) {
//
//         existingMeeting = m;
//
//         if (m['date'] != null) {
//           selectedDate = DateTime.tryParse(m['date']);
//           if (selectedDate != null) {
//             selectedTime = TimeOfDay.fromDateTime(selectedDate!);
//           }
//         }
//
//         cityController.text = m['city'] ?? '';
//         venueController.text = m['place'] ?? '';
//
//         setState(() {});
//         break;
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     cityController.dispose();
//     venueController.dispose();
//     super.dispose();
//   }
//
//   void pickDate() async {
//     final picked = await showDatePicker(
//       context: context,
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       initialDate: selectedDate ?? DateTime.now(),
//     );
//
//     if (picked != null) {
//       setState(() {
//         selectedDate = picked;
//       });
//     }
//   }
//
//   void pickTime() async {
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: selectedTime ?? TimeOfDay.now(),
//     );
//
//     if (picked != null) {
//       setState(() {
//         selectedTime = picked;
//       });
//     }
//   }
//
//   void saveMeeting() async {
//
//     if (selectedDate == null || selectedTime == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please pick date and time")),
//       );
//       return;
//     }
//
//     if (cityController.text.isEmpty || venueController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter city and venue")),
//       );
//       return;
//     }
//
//     final dt = DateTime(
//       selectedDate!.year,
//       selectedDate!.month,
//       selectedDate!.day,
//       selectedTime!.hour,
//       selectedTime!.minute,
//     );
//
//     final data = {
//       'user1': widget.interest['sender'],
//       'user2': widget.interest['receiver'],
//       'date': dt.toIso8601String(),
//       'city': cityController.text,
//       'place': venueController.text,
//       'status': 'pending',
//     };
//
//     if (existingMeeting == null) {
//       await DatabaseHelper.instance.createMeeting(data);
//     } else {
//       await DatabaseHelper.instance
//           .updateMeeting(data, existingMeeting!['id']);
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(existingMeeting == null
//             ? "Meeting scheduled successfully"
//             : "Meeting updated successfully"),
//       ),
//     );
//
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text("Schedule Meeting"),
//         centerTitle: true,
//         backgroundColor: const Color(0xFFE91E63),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Card(
//           elevation: 6,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /// Header
//                 Row(
//                   children: [
//                     const CircleAvatar(
//                       radius: 24,
//                       backgroundColor: Color(0xFFE91E63),
//                       child: Icon(Icons.favorite, color: Colors.white),
//                     ),
//                     const SizedBox(width: 15),
//                     Expanded(
//                       child: Text(
//                         "${widget.interest['sender']} ❤ ${widget.interest['receiver']}",
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 TextField(
//                   controller: cityController,
//                   decoration: const InputDecoration(labelText: "City"),
//                 ),
//
//                 const SizedBox(height: 15),
//
//                 TextField(
//                   controller: venueController,
//                   decoration: const InputDecoration(labelText: "Venue"),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 Row(
//                   children: [
//
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: pickDate,
//                         child: Text(
//                           selectedDate == null
//                               ? "Pick Date"
//                               : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(width: 15),
//
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: pickTime,
//                         child: Text(
//                           selectedTime == null
//                               ? "Pick Time"
//                               : "${selectedTime!.hour.toString().padLeft(2,'0')}:${selectedTime!.minute.toString().padLeft(2,'0')}",
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: saveMeeting,
//                     child: Text(
//                       existingMeeting == null
//                           ? "Confirm Meeting"
//                           : "Update Meeting",
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import 'package:matrimony_app/models/interest_model.dart';

class AdminMeetingPage extends StatefulWidget {
  final Interest interest; // ✅ CHANGE

  const AdminMeetingPage({super.key, required this.interest});

  @override
  State<AdminMeetingPage> createState() => _AdminMeetingPageState();
}

class _AdminMeetingPageState extends State<AdminMeetingPage> {

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  final cityController = TextEditingController();
  final venueController = TextEditingController();

  Map<String, dynamic>? existingMeeting;

  @override
  void initState() {
    super.initState();
    loadExistingMeeting();
  }

  /// 🔥 Load existing meeting from DB
  Future<void> loadExistingMeeting() async {

    final data = await DatabaseHelper.instance
        .getMeetings(widget.interest.sender);

    for (var m in data) {

      if ((m['user1'] == widget.interest.sender &&
          m['user2'] == widget.interest.receiver) ||
          (m['user1'] == widget.interest.receiver &&
              m['user2'] == widget.interest.sender)) {

        existingMeeting = m;

        if (m['date'] != null) {
          selectedDate = DateTime.tryParse(m['date']);
          if (selectedDate != null) {
            selectedTime = TimeOfDay.fromDateTime(selectedDate!);
          }
        }

        cityController.text = m['city'] ?? '';
        venueController.text = m['place'] ?? '';

        setState(() {});
        break;
      }
    }
  }

  @override
  void dispose() {
    cityController.dispose();
    venueController.dispose();
    super.dispose();
  }

  void pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: selectedDate ?? DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void saveMeeting() async {

    if (selectedDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please pick date and time")),
      );
      return;
    }

    if (cityController.text.isEmpty || venueController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter city and venue")),
      );
      return;
    }

    final dt = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    final data = {
      'user1': widget.interest.sender,   // ✅ CHANGE
      'user2': widget.interest.receiver, // ✅ CHANGE
      'date': dt.toIso8601String(),
      'city': cityController.text,
      'place': venueController.text,
      'status': 'pending',
    };

    if (existingMeeting == null) {
      await DatabaseHelper.instance.createMeeting(data);
    } else {
      await DatabaseHelper.instance
          .updateMeeting(data, existingMeeting!['id']);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(existingMeeting == null
            ? "Meeting scheduled successfully"
            : "Meeting updated successfully"),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Schedule Meeting"),
        centerTitle: true,
        backgroundColor: const Color(0xFFE91E63),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Header
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFFE91E63),
                      child: Icon(Icons.favorite, color: Colors.white),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "${widget.interest.sender} ❤ ${widget.interest.receiver}", // ✅ CHANGE
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                TextField(
                  controller: cityController,
                  decoration: const InputDecoration(labelText: "City"),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: venueController,
                  decoration: const InputDecoration(labelText: "Venue"),
                ),

                const SizedBox(height: 25),

                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton(
                        onPressed: pickDate,
                        child: Text(
                          selectedDate == null
                              ? "Pick Date"
                              : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: pickTime,
                        child: Text(
                          selectedTime == null
                              ? "Pick Time"
                              : "${selectedTime!.hour.toString().padLeft(2,'0')}:${selectedTime!.minute.toString().padLeft(2,'0')}",
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: saveMeeting,
                    child: Text(
                      existingMeeting == null
                          ? "Confirm Meeting"
                          : "Update Meeting",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}