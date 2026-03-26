// // class User {
// //   String name;
// //   String email;
// //   String password;
// //   int age;
// //   String city;
// //   String bio;
// //
// //   User({
// //     required this.name,
// //     required this.email,
// //     required this.password,
// //     required this.age,
// //     required this.city,
// //     required this.bio,
// //   });
// // }
// //
// // List<User> users = [];
//
//
// class User {
//   int? id;
//   String name;
//   String email;
//   String password;
//   int age;
//   String city;
//   String bio;
//
//   User({
//     this.id,
//     required this.name,
//     required this.email,
//     required this.password,
//     required this.age,
//     required this.city,
//     required this.bio,
//   });
//
//   // 🔹 Object → Map (DB insert/update ma use)
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'email': email,
//       'password': password,
//       'age': age,
//       'city': city,
//       'bio': bio,
//     };
//   }
//
//   // 🔹 Map → Object (DB mathi data leva mate)
//   factory User.fromMap(Map<String, dynamic> map) {
//     return User(
//       id: map['id'],
//       name: map['name'] ?? '',
//       email: map['email'] ?? '',
//       password: map['password'] ?? '',
//       age: map['age'] ?? 0,
//       city: map['city'] ?? '',
//       bio: map['bio'] ?? '',
//     );
//   }
// }
//
// // ❌ REMOVE THIS (DB use kare pachi jarur nathi)
// /// List<User> users = [];

class User {
  int? id;
  String name;
  String email;
  String password;
  int age;
  String city;
  String bio;
  bool isFavorite;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.age,
    required this.city,
    required this.bio,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'age': age,
      'city': city,
      'bio': bio,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
      age: map['age'],
      city: map['city'],
      bio: map['bio'],
      isFavorite: map['isFavorite'] == 1,
    );
  }
}