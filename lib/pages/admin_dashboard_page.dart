// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/database/database_helper.dart';
// //
// // class AdminDashboardPage extends StatefulWidget {
// //   const AdminDashboardPage({super.key});
// //
// //   @override
// //   State<AdminDashboardPage> createState() => _AdminDashboardPageState();
// // }
// //
// // class _AdminDashboardPageState extends State<AdminDashboardPage> {
// //
// //   int totalUsers = 0;
// //   int totalInterests = 0;
// //   int totalMeetings = 0;
// //   int favourites = 0;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadStats();
// //   }
// //
// //   /// 🔥 LOAD ALL STATS
// //   Future<void> loadStats() async {
// //
// //     final db = await DatabaseHelper.instance.database;
// //
// //     final users = await db.query('users');
// //     final interests = await db.query('interests');
// //     final meetings = await db.query('meetings');
// //
// //     final fav = users.where((u) => u['isFavorite'] == 1).length;
// //
// //     setState(() {
// //       totalUsers = users.length;
// //       totalInterests = interests.length;
// //       totalMeetings = meetings.length;
// //       favourites = fav;
// //     });
// //   }
// //
// //   /// 🔷 STAT CARD UI
// //   Widget statCard(String title, int value, IconData icon, Color color) {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.1),
// //         borderRadius: BorderRadius.circular(15),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(icon, size: 30, color: color),
// //           const SizedBox(height: 10),
// //           Text(
// //             value.toString(),
// //             style: TextStyle(
// //               fontSize: 22,
// //               fontWeight: FontWeight.bold,
// //               color: color,
// //             ),
// //           ),
// //           const SizedBox(height: 5),
// //           Text(title),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Admin Dashboard"),
// //         backgroundColor: const Color(0xFFE91E63),
// //         centerTitle: true,
// //       ),
// //
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: GridView.count(
// //           crossAxisCount: 2,
// //           crossAxisSpacing: 12,
// //           mainAxisSpacing: 12,
// //           children: [
// //
// //             statCard("Total Users", totalUsers, Icons.people, Colors.blue),
// //
// //             statCard("Interests", totalInterests, Icons.favorite, Colors.pink),
// //
// //             statCard("Meetings", totalMeetings, Icons.event, Colors.green),
// //
// //             statCard("Favourites", favourites, Icons.star, Colors.orange),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/pages/admin_page.dart';
// import 'package:matrimony_app/pages/admin_users_page.dart';
// import 'package:matrimony_app/pages/login_page.dart';
//
// class AdminDashboardPage extends StatelessWidget {
//   const AdminDashboardPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Admin Dashboard"),
//         backgroundColor: const Color(0xFFE91E63),
//       ),
//
//       /// 🔥 HAMBURGER MENU
//       drawer: Drawer(
//         child: ListView(
//           children: [
//
//             const DrawerHeader(
//               decoration: BoxDecoration(
//                 color: Color(0xFFE91E63),
//               ),
//               child: Text(
//                 "Admin Panel",
//                 style: TextStyle(color: Colors.white, fontSize: 20),
//               ),
//             ),
//
//             /// 👥 USERS
//             ListTile(
//               leading: const Icon(Icons.people),
//               title: const Text("View Users"),
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const AdminUsersPage(),
//                   ),
//                 );
//               },
//             ),
//
//             /// ❤️ INTERESTS (TARO AdminPage)
//             ListTile(
//               leading: const Icon(Icons.favorite),
//               title: const Text("Manage Interests"),
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => const AdminPage(),
//                   ),
//                 );
//               },
//             ),
//
//             /// 🚪 LOGOUT
//             ListTile(
//               leading: const Icon(Icons.logout),
//               title: const Text("Logout"),
//               onTap: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (_) => const LoginPage()),
//                       (route) => false,
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//
//       /// 🔥 DASHBOARD UI
//       // body: Padding(
//       //   padding: const EdgeInsets.all(16),
//       //   child: Column(
//       //     children: [
//       //
//       //       /// TITLE
//       //       const Align(
//       //         alignment: Alignment.centerLeft,
//       //         child: Text(
//       //           "Overview",
//       //           style: TextStyle(
//       //             fontSize: 22,
//       //             fontWeight: FontWeight.bold,
//       //           ),
//       //         ),
//       //       ),
//       //
//       //       const SizedBox(height: 20),
//       //
//       //       /// CARDS
//       //       Row(
//       //         children: [
//       //           Expanded(child: _card("Users", Icons.people)),
//       //           const SizedBox(width: 10),
//       //           Expanded(child: _card("Interests", Icons.favorite)),
//       //         ],
//       //       ),
//       //
//       //       const SizedBox(height: 15),
//       //
//       //       Row(
//       //         children: [
//       //           Expanded(child: _card("Meetings", Icons.event)),
//       //           const SizedBox(width: 10),
//       //           Expanded(child: _card("Reports", Icons.bar_chart)),
//       //         ],
//       //       ),
//       //     ],
//       //   ),
//       // ),
//
//     );
//   }
//
//   Widget _card(String title, IconData icon) {
//     return Card(
//       elevation: 4,
//       child: Container(
//         height: 100,
//         alignment: Alignment.center,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 30, color: Color(0xFFE91E63)),
//             const SizedBox(height: 10),
//             Text(title),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import 'package:matrimony_app/pages/admin_page.dart';
import 'package:matrimony_app/pages/admin_users_page.dart';
import 'package:matrimony_app/pages/login_page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {

  int totalUsers = 0;
  int totalInterests = 0;
  int totalMeetings = 0;
  int favourites = 0;

  @override
  void initState() {
    super.initState();
    loadStats();
  }

  /// 🔥 LOAD ALL STATS
  Future<void> loadStats() async {

    final db = await DatabaseHelper.instance.database;

    final users = await db.query('users');
    final interests = await db.query('interests');
    final meetings = await db.query('meetings');

    final fav = users.where((u) => u['isFavorite'] == 1).length;

    setState(() {
      totalUsers = users.length;
      totalInterests = interests.length;
      totalMeetings = meetings.length;
      favourites = fav;
    });
  }

  /// 🔷 STAT CARD UI
  Widget statCard(String title, int value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: color),
          const SizedBox(height: 10),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      /// 🔥 APPBAR WITH HAMBURGER
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,
      ),

      /// 🔥 DRAWER (HAMBURGER MENU)
      drawer: Drawer(
        child: ListView(
          children: [

            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFE91E63),
              ),

              child: Text(
                "Admin Panel",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            /// 👥 USERS
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("View Users"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminUsersPage(),
                  ),
                );
              },
            ),

            /// ❤️ INTERESTS
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text("Manage Interests"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminPage(),
                  ),
                );
              },
            ),

            /// 🔄 REFRESH STATS
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text("Refresh Dashboard"),
              onTap: () {
                Navigator.pop(context);
                loadStats();
              },
            ),

            /// 🚪 LOGOUT
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      /// 🔥 SAME DASHBOARD DESIGN
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [

            statCard("Total Users", totalUsers, Icons.people, Colors.blue),

            statCard("Interests", totalInterests, Icons.favorite, Colors.pink),

            statCard("Meetings", totalMeetings, Icons.event, Colors.green),

            statCard("Favourites", favourites, Icons.star, Colors.orange),
          ],
        ),
      ),
    );
  }
}