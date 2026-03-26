// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/database/database_helper.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// //
// // class FavouritePage extends StatefulWidget {
// //   const FavouritePage({super.key});
// //
// //   @override
// //   State<FavouritePage> createState() => _FavouritePageState();
// // }
// //
// // class _FavouritePageState extends State<FavouritePage> {
// //
// //   List<User> favUsers = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadFav();
// //   }
// //
// //   Future<void> loadFav() async {
// //     final data = await DatabaseHelper.instance.getFavouriteUsers();
// //
// //     setState(() {
// //       favUsers = data.map((e) => User.fromMap(e)).toList();
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Favourite Users"),
// //         backgroundColor: const Color(0xFFE91E63),
// //         centerTitle: true,
// //       ),
// //
// //       body: favUsers.isEmpty
// //           ? const Center(child: Text("No Favourite Users"))
// //           : ListView.builder(
// //         padding: const EdgeInsets.all(15),
// //         itemCount: favUsers.length,
// //         itemBuilder: (context, index) {
// //
// //           final u = favUsers[index];
// //
// //           return Card(
// //             child: ListTile(
// //               leading: const CircleAvatar(
// //                 backgroundColor: Color(0xFFE91E63),
// //                 child: Icon(Icons.person, color: Colors.white),
// //               ),
// //               title: Text(u.name),
// //               subtitle: Text("${u.age} yrs • ${u.city}"),
// //
// //               trailing: IconButton(
// //                 icon: const Icon(Icons.delete, color: Colors.red),
// //                 onPressed: () async {
// //                   await DatabaseHelper.instance
// //                       .toggleFavourite(u.id!, 0);
// //
// //                   loadFav();
// //                 },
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
// class FavouritePage extends StatefulWidget {
//   final User currentUser; // ✅ IMPORTANT
//
//   const FavouritePage({super.key, required this.currentUser});
//
//   @override
//   State<FavouritePage> createState() => _FavouritePageState();
// }
//
// class _FavouritePageState extends State<FavouritePage> {
//
//   List<User> favUsers = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadFav();
//   }
//
//   Future<void> loadFav() async {
//
//     /// ✅ Only current user's favourites
//     final data = await DatabaseHelper.instance
//         .getFavouriteUsers(widget.currentUser.email);
//
//     setState(() {
//       favUsers = data.map((e) => User.fromMap(e)).toList();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Favourite Users"),
//         backgroundColor: const Color(0xFFE91E63),
//         centerTitle: true,
//       ),
//
//       body: favUsers.isEmpty
//           ? const Center(child: Text("No Favourite Users"))
//           : ListView.builder(
//         padding: const EdgeInsets.all(15),
//         itemCount: favUsers.length,
//         itemBuilder: (context, index) {
//
//           final u = favUsers[index];
//
//           return Card(
//             child: ListTile(
//               leading: const CircleAvatar(
//                 backgroundColor: Color(0xFFE91E63),
//                 child: Icon(Icons.person, color: Colors.white),
//               ),
//               title: Text(u.name),
//               subtitle: Text("${u.age} yrs • ${u.city}"),
//
//               trailing: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 onPressed: () async {
//
//                   /// ❌ remove favourite ONLY for this user
//                   await DatabaseHelper.instance.removeFavourite(
//                     widget.currentUser.email,
//                     u.id as String,
//                   );
//
//                   loadFav();
//                 },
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

class FavouritePage extends StatefulWidget {
  final User currentUser;

  const FavouritePage({super.key, required this.currentUser});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {

  List<User> favUsers = [];

  @override
  void initState() {
    super.initState();
    loadFav();
  }

  Future<void> loadFav() async {

    /// ✅ Get favourites of current user
    final data = await DatabaseHelper.instance
        .getFavouriteUsers(widget.currentUser.email);

    if (!mounted) return;

    setState(() {
      favUsers = data.map((e) => User.fromMap(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Favourite Users"),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
      ),

      body: favUsers.isEmpty
          ? const Center(child: Text("No Favourite Users"))
          : ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: favUsers.length,
        itemBuilder: (context, index) {

          final u = favUsers[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE91E63),
                child: Icon(Icons.person, color: Colors.white),
              ),

              title: Text(
                u.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text("${u.age} yrs • ${u.city}"),

              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () async {

                  /// ❌ REMOVE using EMAIL (NOT ID)
                  await DatabaseHelper.instance.removeFavourite(
                    widget.currentUser.email,
                    u.email, // ✅ FIXED
                  );

                  loadFav();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}