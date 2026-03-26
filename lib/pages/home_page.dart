// // // import 'package:flutter/material.dart';
// // // import 'package:matrimony_app/models/user_model.dart';
// // // import 'package:matrimony_app/pages/matches_page.dart';
// // // import 'package:matrimony_app/pages/meetings_page.dart';
// // // import 'package:matrimony_app/pages/profile_page.dart';
// // // import 'package:matrimony_app/pages/my_requests_page.dart';
// // //
// // // class HomePage extends StatefulWidget {
// // //   final User currentUser;
// // //   const HomePage({super.key, required this.currentUser});
// // //
// // //   @override
// // //   State<HomePage> createState() => _HomePageState();
// // // }
// // //
// // // class _HomePageState extends State<HomePage> {
// // //   int selectedIndex = 0;
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final pages = [
// // //       MatchesPage(currentUser: widget.currentUser),
// // //       MyRequestsPage(currentUser: widget.currentUser),
// // //       MeetingsPage(currentUser: widget.currentUser),
// // //       ProfilePage(currentUser: widget.currentUser),
// // //     ];
// // //
// // //     return Scaffold(
// // //       body: pages[selectedIndex],
// // //       bottomNavigationBar: BottomNavigationBar(
// // //         type: BottomNavigationBarType.fixed,
// // //         currentIndex: selectedIndex,
// // //         selectedItemColor: Colors.pink,
// // //         unselectedItemColor: Colors.grey,
// // //         onTap: (index) {
// // //           setState(() {
// // //             selectedIndex = index;
// // //           });
// // //         },
// // //         items: [
// // //           BottomNavigationBarItem(
// // //               icon: Icon(Icons.favorite), label: "Matches"),
// // //           BottomNavigationBarItem(
// // //               icon: Icon(Icons.list_alt), label: "Requests"),
// // //           BottomNavigationBarItem(
// // //               icon: Icon(Icons.event), label: "Meetings"),
// // //           BottomNavigationBarItem(
// // //               icon: Icon(Icons.person), label: "Profile"),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// //
// //
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// // import 'package:matrimony_app/pages/matches_page.dart';
// // import 'package:matrimony_app/pages/meetings_page.dart';
// // import 'package:matrimony_app/pages/profile_page.dart';
// // import 'package:matrimony_app/pages/my_requests_page.dart';
// //
// // class HomePage extends StatefulWidget {
// //   final User currentUser;
// //   const HomePage({super.key, required this.currentUser});
// //
// //   @override
// //   State<HomePage> createState() => _HomePageState();
// // }
// //
// // class _HomePageState extends State<HomePage> {
// //   int selectedIndex = 0;
// //
// //   late final List<Widget> pages;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     /// 🔥 Initialize pages once (performance improve)
// //     pages = [
// //       MatchesPage(currentUser: widget.currentUser),
// //       MyRequestsPage(currentUser: widget.currentUser),
// //       MeetingsPage(currentUser: widget.currentUser),
// //       ProfilePage(currentUser: widget.currentUser),
// //     ];
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: pages[selectedIndex],
// //
// //       bottomNavigationBar: BottomNavigationBar(
// //         type: BottomNavigationBarType.fixed,
// //         currentIndex: selectedIndex,
// //         selectedItemColor: Colors.pink,
// //         unselectedItemColor: Colors.grey,
// //
// //         onTap: (index) {
// //           setState(() {
// //             selectedIndex = index;
// //           });
// //         },
// //
// //         items: const [
// //           BottomNavigationBarItem(
// //               icon: Icon(Icons.favorite), label: "Matches"),
// //           BottomNavigationBarItem(
// //               icon: Icon(Icons.list_alt), label: "Requests"),
// //           BottomNavigationBarItem(
// //               icon: Icon(Icons.event), label: "Meetings"),
// //           BottomNavigationBarItem(
// //               icon: Icon(Icons.person), label: "Profile"),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/pages/matches_page.dart';
// import 'package:matrimony_app/pages/meetings_page.dart';
// import 'package:matrimony_app/pages/profile_page.dart';
// import 'package:matrimony_app/pages/my_requests_page.dart';
//
// class HomePage extends StatefulWidget {
//   final User currentUser;
//   const HomePage({super.key, required this.currentUser});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   int selectedIndex = 0;
//
//   late final List<Widget> pages;
//
//   @override
//   void initState() {
//     super.initState();
//
//     /// ✅ Pages initialize once
//     pages = [
//       MatchesPage(currentUser: widget.currentUser),
//       MyRequestsPage(currentUser: widget.currentUser),
//       MeetingsPage(currentUser: widget.currentUser),
//       ProfilePage(currentUser: widget.currentUser),
//     ];
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea( // ✅ small improvement (UI safe)
//         child: pages[selectedIndex],
//       ),
//
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: selectedIndex,
//         selectedItemColor: Color(0xFFE91E63), // ✅ consistent color
//         unselectedItemColor: Colors.grey,
//
//         onTap: (index) {
//           if (selectedIndex != index) { // ✅ unnecessary rebuild avoid
//             setState(() {
//               selectedIndex = index;
//             });
//           }
//         },
//
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.favorite), label: "Matches"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.list_alt), label: "Requests"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.event), label: "Meetings"),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.person), label: "Profile"),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/pages/matches_page.dart';
import 'package:matrimony_app/pages/meetings_page.dart';
import 'package:matrimony_app/pages/profile_page.dart';
import 'package:matrimony_app/pages/my_requests_page.dart';
import 'package:matrimony_app/pages/favourite_page.dart'; // ✅ ADD THIS

class HomePage extends StatefulWidget {
  final User currentUser;
  const HomePage({super.key, required this.currentUser});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    /// 🔥 Pages (Favourite added)
    pages = [
      MatchesPage(currentUser: widget.currentUser),
      MyRequestsPage(currentUser: widget.currentUser),
      FavouritePage(currentUser: widget.currentUser,), // ⭐ NEW PAGE
      MeetingsPage(currentUser: widget.currentUser),
      ProfilePage(currentUser: widget.currentUser),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: pages[selectedIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFFE91E63),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (selectedIndex != index) {
            setState(() {
              selectedIndex = index;
            });
          }
        },

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: "Matches"),

          BottomNavigationBarItem(
              icon: Icon(Icons.list_alt), label: "Requests"),

          /// ⭐ NEW FAVOURITE BUTTON
          BottomNavigationBarItem(
              icon: Icon(Icons.star), label: "Favourites"),

          BottomNavigationBarItem(
              icon: Icon(Icons.event), label: "Meetings"),

          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}