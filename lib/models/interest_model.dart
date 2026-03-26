// class Interest {
//   String from;
//   String to;
//   String status;
//   bool meetingFixed;
//
//   Interest({
//     required this.from,
//     required this.to,
//     this.status = 'pending',
//     bool? meetingFixed,
//   }) : meetingFixed = meetingFixed ?? false;
// }
//
// List<Interest> interests = [];

class Interest {
  int? id;
  String sender;
  String receiver;
  String status;
  bool meetingFixed;

  Interest({
    this.id,
    required this.sender,
    required this.receiver,
    this.status = 'pending',
    this.meetingFixed = false,
  });

  /// 🔹 Object → Map (DB insert/update)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sender': sender,
      'receiver': receiver,
      'status': status,
      'meetingFixed': meetingFixed ? 1 : 0,
    };
  }

  /// 🔹 Map → Object (DB → model)
  factory Interest.fromMap(Map<String, dynamic> map) {
    return Interest(
      id: map['id'],
      sender: map['sender'] ?? '',
      receiver: map['receiver'] ?? '',
      status: map['status'] ?? 'pending',
      meetingFixed: map['meetingFixed'] == 1,
    );
  }
}

/// ❌ REMOVE THIS (DB use kare pachi jarur nathi)
/// List<Interest> interests = [];