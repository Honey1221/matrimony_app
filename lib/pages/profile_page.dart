// // // import 'package:flutter/material.dart';
// // // import 'package:matrimony_app/models/user_model.dart';
// // // import 'package:matrimony_app/pages/login_page.dart';
// // //
// // // class ProfilePage extends StatelessWidget {
// // //   final User currentUser;
// // //   const ProfilePage({super.key, required this.currentUser});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.grey.shade100,
// // //       appBar: AppBar(
// // //         title: Text("Profile"),
// // //         backgroundColor: Color(0xFFE91E63),
// // //         centerTitle: true,
// // //       ),
// // //       body: SingleChildScrollView(
// // //         padding: EdgeInsets.all(18),
// // //         child: Column(
// // //           children: [
// // //
// // //             /// Profile Card
// // //             Card(
// // //               elevation: 4,
// // //               shape: RoundedRectangleBorder(
// // //                 borderRadius: BorderRadius.circular(20),
// // //               ),
// // //               child: Padding(
// // //                 padding: EdgeInsets.all(20),
// // //                 child: Column(
// // //                   children: [
// // //
// // //                     /// Avatar
// // //                     Container(
// // //                       decoration: BoxDecoration(
// // //                         shape: BoxShape.circle,
// // //                         border: Border.all(
// // //                           color: Color(0xFFE91E63),
// // //                           width: 2,
// // //                         ),
// // //                       ),
// // //                       child: CircleAvatar(
// // //                         radius: 45,
// // //                         backgroundColor: Color(0xFFE91E63),
// // //                         child: Icon(
// // //                           Icons.person,
// // //                           size: 50,
// // //                           color: Colors.white,
// // //                         ),
// // //                       ),
// // //                     ),
// // //
// // //                     SizedBox(height: 15),
// // //
// // //                     /// Name
// // //                     Text(
// // //                       currentUser.name,
// // //                       style: TextStyle(
// // //                         fontSize: 20,
// // //                         fontWeight: FontWeight.bold,
// // //                       ),
// // //                     ),
// // //
// // //                     SizedBox(height: 5),
// // //
// // //                     /// Email
// // //                     Text(
// // //                       currentUser.email,
// // //                       style: TextStyle(
// // //                         color: Colors.grey.shade600,
// // //                       ),
// // //                     ),
// // //
// // //                     SizedBox(height: 18),
// // //
// // //                     Divider(),
// // //
// // //                     SizedBox(height: 15),
// // //
// // //                     /// Age
// // //                     Row(
// // //                       children: [
// // //                         Icon(Icons.cake,
// // //                             color: Color(0xFFE91E63)),
// // //                         SizedBox(width: 10),
// // //                         Text(
// // //                           "${currentUser.age} Years Old",
// // //                           style: TextStyle(fontSize: 15),
// // //                         ),
// // //                       ],
// // //                     ),
// // //
// // //                     SizedBox(height: 15),
// // //
// // //                     /// City
// // //                     Row(
// // //                       children: [
// // //                         Icon(Icons.location_on,
// // //                             color: Color(0xFFE91E63)),
// // //                         SizedBox(width: 10),
// // //                         Text(
// // //                           currentUser.city,
// // //                           style: TextStyle(fontSize: 15),
// // //                         ),
// // //                       ],
// // //                     ),
// // //
// // //                     SizedBox(height: 15),
// // //
// // //                     /// Bio
// // //                     Row(
// // //                       crossAxisAlignment:
// // //                       CrossAxisAlignment.start,
// // //                       children: [
// // //                         Icon(Icons.description,
// // //                             color: Color(0xFFE91E63)),
// // //                         SizedBox(width: 10),
// // //                         Expanded(
// // //                           child: Text(
// // //                             currentUser.bio,
// // //                             style:
// // //                             TextStyle(fontSize: 15),
// // //                           ),
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //             SizedBox(height: 30),
// // //
// // //             /// Logout Button
// // //             SizedBox(
// // //               width: double.infinity,
// // //               height: 50,
// // //               child: ElevatedButton(
// // //                 style: ElevatedButton.styleFrom(
// // //                   backgroundColor: Color(0xFFE91E63),
// // //                   shape: RoundedRectangleBorder(
// // //                     borderRadius:
// // //                     BorderRadius.circular(14),
// // //                   ),
// // //                 ),
// // //                 onPressed: () {
// // //                   Navigator.pushAndRemoveUntil(
// // //                     context,
// // //                     MaterialPageRoute(
// // //                         builder: (_) => LoginPage()),
// // //                         (route) => false,
// // //                   );
// // //                 },
// // //                 child: Text(
// // //                   "Logout",
// // //                   style: TextStyle(
// // //                     fontSize: 16,
// // //                     color: Colors.white,
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// // import 'package:matrimony_app/pages/login_page.dart';
// //
// // class ProfilePage extends StatelessWidget {
// //   final User currentUser;
// //   const ProfilePage({super.key, required this.currentUser});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: const Text("Profile"),
// //         backgroundColor: Color(0xFFE91E63),
// //         centerTitle: true,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(18),
// //         child: Column(
// //           children: [
// //
// //             /// Profile Card
// //             Card(
// //               elevation: 4,
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(20),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.all(20),
// //                 child: Column(
// //                   children: [
// //
// //                     /// Avatar
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         shape: BoxShape.circle,
// //                         border: Border.all(
// //                           color: const Color(0xFFE91E63),
// //                           width: 2,
// //                         ),
// //                       ),
// //                       child: const CircleAvatar(
// //                         radius: 45,
// //                         backgroundColor: Color(0xFFE91E63),
// //                         child: Icon(
// //                           Icons.person,
// //                           size: 50,
// //                           color: Colors.white,
// //                         ),
// //                       ),
// //                     ),
// //
// //                     const SizedBox(height: 15),
// //
// //                     /// Name
// //                     Text(
// //                       currentUser.name,
// //                       style: const TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //
// //                     const SizedBox(height: 5),
// //
// //                     /// Email
// //                     Text(
// //                       currentUser.email,
// //                       style: TextStyle(
// //                         color: Colors.grey.shade600,
// //                       ),
// //                     ),
// //
// //                     const SizedBox(height: 18),
// //                     const Divider(),
// //                     const SizedBox(height: 15),
// //
// //                     /// Age
// //                     Row(
// //                       children: [
// //                         const Icon(Icons.cake,
// //                             color: Color(0xFFE91E63)),
// //                         const SizedBox(width: 10),
// //                         Text(
// //                           "${currentUser.age} Years Old",
// //                           style: const TextStyle(fontSize: 15),
// //                         ),
// //                       ],
// //                     ),
// //
// //                     const SizedBox(height: 15),
// //
// //                     /// City
// //                     Row(
// //                       children: [
// //                         const Icon(Icons.location_on,
// //                             color: Color(0xFFE91E63)),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: Text(
// //                             currentUser.city,
// //                             style: const TextStyle(fontSize: 15),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //
// //                     const SizedBox(height: 15),
// //
// //                     /// Bio
// //                     Row(
// //                       crossAxisAlignment:
// //                       CrossAxisAlignment.start,
// //                       children: [
// //                         const Icon(Icons.description,
// //                             color: Color(0xFFE91E63)),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: Text(
// //                             currentUser.bio,
// //                             style:
// //                             const TextStyle(fontSize: 15),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //
// //             const SizedBox(height: 30),
// //
// //             /// Logout Button
// //             SizedBox(
// //               width: double.infinity,
// //               height: 50,
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFFE91E63),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius:
// //                     BorderRadius.circular(14),
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   Navigator.pushAndRemoveUntil(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (_) => const LoginPage()),
// //                         (route) => false,
// //                   );
// //                 },
// //                 child: const Text(
// //                   "Logout",
// //                   style: TextStyle(
// //                     fontSize: 16,
// //                     color: Colors.white,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/database/database_helper.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/pages/login_page.dart';
//
// class ProfilePage extends StatefulWidget {
//   final User currentUser;
//   const ProfilePage({super.key, required this.currentUser});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//
//   bool isEditing = false;
//
//   late TextEditingController nameCtrl;
//   late TextEditingController ageCtrl;
//   late TextEditingController cityCtrl;
//   late TextEditingController bioCtrl;
//
//   @override
//   void initState() {
//     super.initState();
//
//     nameCtrl = TextEditingController(text: widget.currentUser.name);
//     ageCtrl = TextEditingController(text: widget.currentUser.age.toString());
//     cityCtrl = TextEditingController(text: widget.currentUser.city);
//     bioCtrl = TextEditingController(text: widget.currentUser.bio);
//   }
//
//   /// 🔥 UPDATE USER IN DB
//   Future<void> updateProfile() async {
//
//     final updatedData = {
//       'name': nameCtrl.text,
//       'age': int.tryParse(ageCtrl.text) ?? 0,
//       'city': cityCtrl.text,
//       'bio': bioCtrl.text,
//     };
//
//     await DatabaseHelper.instance.updateUser(
//       updatedData,
//       widget.currentUser.id!,
//     );
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Profile Updated")),
//     );
//
//     setState(() {
//       isEditing = false;
//
//       /// 🔄 Update local object
//       widget.currentUser.name = nameCtrl.text;
//       widget.currentUser.age = int.tryParse(ageCtrl.text) ?? 0;
//       widget.currentUser.city = cityCtrl.text;
//       widget.currentUser.bio = bioCtrl.text;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text("Profile"),
//         backgroundColor: const Color(0xFFE91E63),
//         centerTitle: true,
//
//         actions: [
//           IconButton(
//             icon: Icon(isEditing ? Icons.close : Icons.edit),
//             onPressed: () {
//               setState(() {
//                 isEditing = !isEditing;
//               });
//             },
//           )
//         ],
//       ),
//
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(18),
//         child: Column(
//           children: [
//
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//
//                     const CircleAvatar(
//                       radius: 45,
//                       backgroundColor: Color(0xFFE91E63),
//                       child: Icon(Icons.person,
//                           size: 50, color: Colors.white),
//                     ),
//
//                     const SizedBox(height: 15),
//
//                     /// NAME
//                     isEditing
//                         ? TextField(
//                       controller: nameCtrl,
//                       decoration: const InputDecoration(labelText: "Name"),
//                     )
//                         : Text(
//                       widget.currentUser.name,
//                       style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     Text(widget.currentUser.email,
//                         style: TextStyle(color: Colors.grey.shade600)),
//
//                     const SizedBox(height: 20),
//                     const Divider(),
//
//                     /// AGE
//                     isEditing
//                         ? TextField(
//                       controller: ageCtrl,
//                       keyboardType: TextInputType.number,
//                       decoration: const InputDecoration(labelText: "Age"),
//                     )
//                         : Row(
//                       children: [
//                         const Icon(Icons.cake, color: Color(0xFFE91E63)),
//                         const SizedBox(width: 10),
//                         Text("${widget.currentUser.age} Years Old"),
//                       ],
//                     ),
//
//                     const SizedBox(height: 15),
//
//                     /// CITY
//                     isEditing
//                         ? TextField(
//                       controller: cityCtrl,
//                       decoration: const InputDecoration(labelText: "City"),
//                     )
//                         : Row(
//                       children: [
//                         const Icon(Icons.location_on,
//                             color: Color(0xFFE91E63)),
//                         const SizedBox(width: 10),
//                         Text(widget.currentUser.city),
//                       ],
//                     ),
//
//                     const SizedBox(height: 15),
//
//                     /// BIO
//                     isEditing
//                         ? TextField(
//                       controller: bioCtrl,
//                       maxLines: 3,
//                       decoration: const InputDecoration(labelText: "Bio"),
//                     )
//                         : Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Icon(Icons.description,
//                             color: Color(0xFFE91E63)),
//                         const SizedBox(width: 10),
//                         Expanded(child: Text(widget.currentUser.bio)),
//                       ],
//                     ),
//
//                     const SizedBox(height: 25),
//
//                     /// SAVE BUTTON
//                     if (isEditing)
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: updateProfile,
//                           child: const Text("Save Changes"),
//                         ),
//                       )
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             /// LOGOUT
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFFE91E63),
//                 ),
//                 onPressed: () {
//                   Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(
//                         builder: (_) => const LoginPage()),
//                         (route) => false,
//                   );
//                 },
//                 child: const Text("Logout",
//                     style: TextStyle(color: Colors.white)),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/pages/login_page.dart';
import 'package:matrimony_app/pages/update_profile_page.dart';

class ProfilePage extends StatefulWidget {
  final User currentUser;
  const ProfilePage({super.key, required this.currentUser});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: const Color(0xFFE91E63),
        centerTitle: true,

        /// 🔥 EDIT BUTTON → NEW PAGE OPEN
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {

              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UpdateProfilePage(
                    user: widget.currentUser,
                  ),
                ),
              );

              if (result == true) {
                setState(() {}); // 🔄 refresh UI
              }
            },
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [

            /// 🔥 PROFILE CARD
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    /// AVATAR
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE91E63),
                          width: 2,
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 45,
                        backgroundColor: Color(0xFFE91E63),
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    /// NAME
                    Text(
                      widget.currentUser.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    /// EMAIL
                    Text(
                      widget.currentUser.email,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),

                    const SizedBox(height: 18),
                    const Divider(),
                    const SizedBox(height: 15),

                    /// AGE
                    Row(
                      children: [
                        const Icon(Icons.cake, color: Color(0xFFE91E63)),
                        const SizedBox(width: 10),
                        Text(
                          "${widget.currentUser.age} Years Old",
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    /// CITY
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Color(0xFFE91E63)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.currentUser.city,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    /// BIO
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.description,
                            color: Color(0xFFE91E63)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.currentUser.bio,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE91E63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const LoginPage()),
                        (route) => false,
                  );
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}