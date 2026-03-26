// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/meeting_model.dart';
// import 'package:matrimony_app/models/interest_model.dart';
//
// class MeetingPage extends StatefulWidget {
//   final Interest interest;
//   const MeetingPage({super.key, required this.interest});
//
//   @override
//   State<MeetingPage> createState() => _MeetingPageState();
// }
//
// class _MeetingPageState extends State<MeetingPage> {
//   final cityCtrl = TextEditingController();
//   final venueCtrl = TextEditingController();
//   DateTime? date;
//   TimeOfDay? time;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Schedule Meeting'),
//         backgroundColor: Color(0xFFE91E63),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Text(
//               '${widget.interest.from} ❤ ${widget.interest.to}',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 20),
//
//             TextField(
//               controller: cityCtrl,
//               decoration: InputDecoration(labelText: 'City'),
//             ),
//             SizedBox(height: 12),
//
//             TextField(
//               controller: venueCtrl,
//               decoration: InputDecoration(labelText: 'Venue'),
//             ),
//             SizedBox(height: 12),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: () async {
//                     date = await showDatePicker(
//                       context: context,
//                       firstDate: DateTime.now(),
//                       lastDate: DateTime(2030),
//                       initialDate: DateTime.now(),
//                     );
//                     setState(() {});
//                   },
//                   child: Text('Pick Date'),
//                 ),
//
//                 SizedBox(width: 10,),
//
//                 ElevatedButton(
//                   onPressed: () async {
//                     time = await showTimePicker(
//                       context: context,
//                       initialTime: TimeOfDay.now(),
//                     );
//                     setState(() {});
//                   },
//                   child: Text('Pick Time'),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: () {
//                 final dt = DateTime(
//                   date!.year,
//                   date!.month,
//                   date!.day,
//                   time!.hour,
//                   time!.minute,
//                 );
//
//                 meetings.add(
//                   Meeting(
//                     userA: widget.interest.from,
//                     userB: widget.interest.to,
//                     dateTime: dt,
//                     city: cityCtrl.text,
//                     venue: venueCtrl.text,
//                   ),
//                 );
//
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text('Meeting Scheduled')),
//                 );
//
//                 Navigator.pop(context);
//               },
//               child: Text('Confirm Meeting'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import 'package:matrimony_app/models/interest_model.dart';

class MeetingPage extends StatefulWidget {
  final Interest interest;
  const MeetingPage({super.key, required this.interest});

  @override
  State<MeetingPage> createState() => _MeetingPageState();
}

class _MeetingPageState extends State<MeetingPage> {

  final cityCtrl = TextEditingController();
  final venueCtrl = TextEditingController();

  DateTime? date;
  TimeOfDay? time;

  @override
  void dispose() {
    cityCtrl.dispose();
    venueCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule Meeting'),
        backgroundColor: const Color(0xFFE91E63),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              // '${widget.interest.from} ❤ ${widget.interest.to}',
              '${widget.interest.sender} ❤ ${widget.interest.receiver}',
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: cityCtrl,
              decoration: const InputDecoration(labelText: 'City'),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: venueCtrl,
              decoration: const InputDecoration(labelText: 'Venue'),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2030),
                      initialDate: DateTime.now(),
                    );

                    if (pickedDate != null) {
                      setState(() {
                        date = pickedDate;
                      });
                    }
                  },
                  child: Text(
                    date == null
                        ? 'Pick Date'
                        : '${date!.day}/${date!.month}/${date!.year}',
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () async {
                    final pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );

                    if (pickedTime != null) {
                      setState(() {
                        time = pickedTime;
                      });
                    }
                  },
                  child: Text(
                    time == null
                        ? 'Pick Time'
                        : '${time!.hour.toString().padLeft(2,'0')}:${time!.minute.toString().padLeft(2,'0')}',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {

                /// 🔥 Basic validation (important)
                if (date == null || time == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Select date & time')),
                  );
                  return;
                }

                if (cityCtrl.text.isEmpty || venueCtrl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter city & venue')),
                  );
                  return;
                }

                final dt = DateTime(
                  date!.year,
                  date!.month,
                  date!.day,
                  time!.hour,
                  time!.minute,
                );

                /// 🔥 SAVE TO DATABASE
                // await DatabaseHelper.instance.createMeeting({
                //   'user1': widget.interest.from,
                //   'user2': widget.interest.to,
                //   'date': dt.toIso8601String(),
                //   'city': cityCtrl.text,
                //   'place': venueCtrl.text,
                //   'status': 'scheduled',
                //   'cancelReason': null,
                // });
                await DatabaseHelper.instance.createMeeting({
                  'user1': widget.interest.sender,
                  'user2': widget.interest.receiver,
                  'date': dt.toIso8601String(),
                  'city': cityCtrl.text,
                  'place': venueCtrl.text,
                  'status': 'scheduled',
                  'cancelReason': null,
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Meeting Scheduled')),
                );

                Navigator.pop(context);
              },
              child: const Text('Confirm Meeting'),
            ),
          ],
        ),
      ),
    );
  }
}