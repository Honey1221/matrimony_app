// class Meeting {
//   String userA;
//   String userB;
//   DateTime dateTime;
//   String city;
//   String venue;
//   String status; // scheduled / completed / cancelled
//   String? cancelReason;
//
//   Meeting({
//     required this.userA,
//     required this.userB,
//     required this.dateTime,
//     required this.city,
//     required this.venue,
//     this.status = 'scheduled',
//     this.cancelReason,
//   });
// }
//
// List<Meeting> meetings = [];


class Meeting {
  int? id;
  String userA;
  String userB;
  DateTime dateTime;
  String city;
  String venue;
  String status; // scheduled / completed / cancelled
  String? cancelReason;

  Meeting({
    this.id,
    required this.userA,
    required this.userB,
    required this.dateTime,
    required this.city,
    required this.venue,
    this.status = 'scheduled',
    this.cancelReason,
  });

  /// 🔹 Object → Map (DB insert/update)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user1': userA,
      'user2': userB,
      'date': dateTime.toIso8601String(),
      'city': city,
      'place': venue,
      'status': status,
      'cancelReason': cancelReason,
    };
  }

  /// 🔹 Map → Object (DB → model)
  factory Meeting.fromMap(Map<String, dynamic> map) {
    return Meeting(
      id: map['id'],
      userA: map['user1'] ?? '',
      userB: map['user2'] ?? '',
      dateTime: DateTime.parse(map['date']),
      city: map['city'] ?? '',
      venue: map['place'] ?? '',
      status: map['status'] ?? 'scheduled',
      cancelReason: map['cancelReason'],
    );
  }
}

/// ❌ REMOVE THIS (DB use pachi jarur nathi)
/// List<Meeting> meetings = [];