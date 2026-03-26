// import 'package:flutter/material.dart';
// import 'package:matrimony_app/database/database_helper.dart';
//
// class AdminUsersPage extends StatefulWidget {
//   const AdminUsersPage({super.key});
//
//   @override
//   State<AdminUsersPage> createState() => _AdminUsersPageState();
// }
//
// class _AdminUsersPageState extends State<AdminUsersPage> {
//
//   List<Map<String, dynamic>> users = [];
//   List<Map<String, dynamic>> filteredUsers = [];
//
//   final searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     loadUsers();
//   }
//
//   /// 🔥 Load users from DB
//   Future<void> loadUsers() async {
//     final data = await DatabaseHelper.instance.getAllUsers();
//
//     setState(() {
//       users = data;
//       filteredUsers = data;
//     });
//   }
//
//   /// 🔍 SEARCH FUNCTION
//   void searchUser(String value) {
//     final result = users.where((u) =>
//     u['name'].toLowerCase().contains(value.toLowerCase()) ||
//         u['email'].toLowerCase().contains(value.toLowerCase())
//     ).toList();
//
//     setState(() {
//       filteredUsers = result;
//     });
//   }
//
//   /// ❤️ TOGGLE FAVORITE
//   Future<void> toggleFavorite(int id, int currentValue) async {
//     await DatabaseHelper.instance.toggleFavorite(
//         id, currentValue == 0);
//
//     loadUsers();
//   }
//
//   /// ❌ DELETE USER
//   Future<void> deleteUser(int id) async {
//     await DatabaseHelper.instance.deleteUser(id);
//     loadUsers();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("All Users"),
//         backgroundColor: const Color(0xFFE91E63),
//         centerTitle: true,
//       ),
//
//       body: Column(
//         children: [
//
//           /// 🔍 SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: TextField(
//               controller: searchController,
//               onChanged: searchUser,
//               decoration: InputDecoration(
//                 hintText: "Search by name or email",
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//           ),
//
//           /// 📋 USER LIST
//           Expanded(
//             child: filteredUsers.isEmpty
//                 ? const Center(child: Text("No Users Found"))
//                 : ListView.builder(
//               itemCount: filteredUsers.length,
//               itemBuilder: (context, index) {
//
//                 final u = filteredUsers[index];
//
//                 return Card(
//                   margin: const EdgeInsets.symmetric(
//                       horizontal: 12, vertical: 6),
//                   child: ListTile(
//
//                     leading: CircleAvatar(
//                       backgroundColor: const Color(0xFFE91E63),
//                       child: Text(
//                         u['name'][0].toUpperCase(),
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                     ),
//
//                     title: Text(u['name']),
//                     subtitle: Text("${u['email']}\n${u['city']}"),
//
//                     isThreeLine: true,
//
//                     /// ❤️ + ❌ ACTIONS
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//
//                         /// DELETE
//                         IconButton(
//                           icon: const Icon(Icons.delete, color: Colors.grey),
//                           onPressed: () => deleteUser(u['id']),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {

  List<Map<String, dynamic>> users = [];
  List<Map<String, dynamic>> filteredUsers = [];

  bool showOnlyFav = false;
  String searchText = "";

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  /// 🔥 LOAD USERS
  Future<void> loadUsers() async {
    final data = await DatabaseHelper.instance.getAllUsers();

    setState(() {
      users = data;
      applyFilter();
    });
  }

  /// 🔥 FILTER + SEARCH
  void applyFilter() {

    List<Map<String, dynamic>> temp = [...users];

    /// Filter favourite
    if (showOnlyFav) {
      temp = temp.where((u) => u['isFavorite'] == 1).toList();
    }

    /// Search
    if (searchText.isNotEmpty) {
      temp = temp.where((u) =>
      u['name'].toLowerCase().contains(searchText.toLowerCase()) ||
          u['email'].toLowerCase().contains(searchText.toLowerCase())
      ).toList();
    }

    filteredUsers = temp;
  }

  /// 🔥 DELETE USER
  void deleteUser(int id) async {
    await DatabaseHelper.instance.deleteUser(id);
    loadUsers();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("User deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("All Users"),
        backgroundColor: const Color(0xFFE91E63),
      ),

      body: Column(
        children: [

          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search by name or email",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                  applyFilter();
                });
              },
            ),
          ),

          /// ⭐ FILTER BUTTON
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    showOnlyFav = !showOnlyFav;
                    applyFilter();
                  });
                },
                icon: const Icon(Icons.star, color: Colors.orange),
                label: Text(
                  showOnlyFav ? "Showing Favourite" : "All Users",
                ),
              ),
            ],
          ),

          /// 👥 USER LIST
          Expanded(
            child: filteredUsers.isEmpty
                ? const Center(child: Text("No users found"))
                : ListView.builder(
              itemCount: filteredUsers.length,
              itemBuilder: (context, index) {

                final user = filteredUsers[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  child: ListTile(

                    /// ⭐ VIEW ONLY
                    leading: Icon(
                      user['isFavorite'] == 1
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.orange,
                    ),

                    title: Text(user['name']),
                    subtitle: Text(user['email']),

                    /// 🗑 DELETE
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteUser(user['id']),
                    ),

                    /// Highlight favourite
                    tileColor: user['isFavorite'] == 1
                        ? Colors.orange.withOpacity(0.1)
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}