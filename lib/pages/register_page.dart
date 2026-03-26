// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// //
// // class RegisterPage extends StatefulWidget {
// //   const RegisterPage({super.key});
// //
// //   @override
// //   State<RegisterPage> createState() => _RegisterPageState();
// // }
// //
// // class _RegisterPageState extends State<RegisterPage> {
// //
// //   final _formKey = GlobalKey<FormState>();
// //
// //   final nameCtrl = TextEditingController();
// //   final emailCtrl = TextEditingController();
// //   final passCtrl = TextEditingController();
// //   final ageCtrl = TextEditingController();
// //   final cityCtrl = TextEditingController();
// //   final bioCtrl = TextEditingController();
// //
// //   void register() {
// //
// //     if (!_formKey.currentState!.validate()) return;
// //
// //     String email = emailCtrl.text.trim().toLowerCase();
// //
// //     /// Duplicate Email Check
// //     for (var u in users) {
// //       if (u.email.toLowerCase() == email) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text("Email already registered")),
// //         );
// //         return;
// //       }
// //     }
// //
// //     users.add(
// //       User(
// //         name: nameCtrl.text.trim(),
// //         email: email,
// //         password: passCtrl.text.trim(),
// //         age: int.parse(ageCtrl.text.trim()),
// //         city: cityCtrl.text.trim(),
// //         bio: bioCtrl.text.trim(),
// //       ),
// //     );
// //
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text("Registration Successful")),
// //     );
// //
// //     Navigator.pop(context);
// //   }
// //
// //   @override
// //   void dispose() {
// //     nameCtrl.dispose();
// //     emailCtrl.dispose();
// //     passCtrl.dispose();
// //     ageCtrl.dispose();
// //     cityCtrl.dispose();
// //     bioCtrl.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         backgroundColor: Color(0xFFE91E63),
// //         title: Text('Register'),
// //       ),
// //       body: SingleChildScrollView(
// //         padding: EdgeInsets.all(20),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             children: [
// //
// //               /// Full Name
// //               TextFormField(
// //                 controller: nameCtrl,
// //                 decoration: InputDecoration(
// //                   labelText: 'Full Name',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.trim().isEmpty) {
// //                     return "Full name is required";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 12),
// //
// //               /// Email
// //               TextFormField(
// //                 controller: emailCtrl,
// //                 keyboardType: TextInputType.emailAddress,
// //                 decoration: InputDecoration(
// //                   labelText: 'Email',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.trim().isEmpty) {
// //                     return "Email is required";
// //                   }
// //                   if (!RegExp(
// //                       r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
// //                       .hasMatch(value.trim())) {
// //                     return "Enter valid email";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 12),
// //
// //               /// Password
// //               TextFormField(
// //                 controller: passCtrl,
// //                 obscureText: true,
// //                 decoration: InputDecoration(
// //                   labelText: 'Password',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.isEmpty) {
// //                     return "Password is required";
// //                   }
// //                   if (value.length < 6) {
// //                     return "Password must be at least 6 characters";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 12),
// //
// //               /// Age
// //               TextFormField(
// //                 controller: ageCtrl,
// //                 keyboardType: TextInputType.number,
// //                 decoration: InputDecoration(
// //                   labelText: 'Age',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.isEmpty) {
// //                     return "Age is required";
// //                   }
// //                   if (int.tryParse(value) == null) {
// //                     return "Enter valid number";
// //                   }
// //                   if (int.parse(value) < 18) {
// //                     return "Minimum age must be 18";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 12),
// //
// //               /// City
// //               TextFormField(
// //                 controller: cityCtrl,
// //                 decoration: InputDecoration(
// //                   labelText: 'City',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.trim().isEmpty) {
// //                     return "City is required";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 12),
// //
// //               /// Bio
// //               TextFormField(
// //                 controller: bioCtrl,
// //                 decoration: InputDecoration(
// //                   labelText: 'Bio',
// //                 ),
// //                 validator: (value) {
// //                   if (value == null || value.trim().isEmpty) {
// //                     return "Bio is required";
// //                   }
// //                   return null;
// //                 },
// //               ),
// //
// //               SizedBox(height: 24),
// //
// //               /// Register Button
// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Color(0xFFE91E63),
// //                   ),
// //                   onPressed: register,
// //                   child: Text(
// //                     'Register',
// //                     style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 16),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/database/database_helper.dart';
//
// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});
//
//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }
//
// class _RegisterPageState extends State<RegisterPage> {
//
//   final _formKey = GlobalKey<FormState>();
//
//   final nameCtrl = TextEditingController();
//   final emailCtrl = TextEditingController();
//   final passCtrl = TextEditingController();
//   final ageCtrl = TextEditingController();
//   final cityCtrl = TextEditingController();
//   final bioCtrl = TextEditingController();
//
//   void register() async {
//
//     if (!_formKey.currentState!.validate()) return;
//
//     String email = emailCtrl.text.trim().toLowerCase();
//
//     /// 🔥 DB mathi duplicate check
//     final allUsers = await DatabaseHelper.instance.getAllUsers();
//
//     for (var u in allUsers) {
//       if (u['email'].toString().toLowerCase() == email) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Email already registered")),
//         );
//         return;
//       }
//     }
//
//     /// 🔥 Create User Object
//     User user = User(
//       name: nameCtrl.text.trim(),
//       email: email,
//       password: passCtrl.text.trim(),
//       age: int.parse(ageCtrl.text.trim()),
//       city: cityCtrl.text.trim(),
//       bio: bioCtrl.text.trim(),
//     );
//
//     /// 🔥 Insert into DB
//     await DatabaseHelper.instance.insertUser(user.toMap());
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Registration Successful")),
//     );
//
//     Navigator.pop(context);
//   }
//
//   @override
//   void dispose() {
//     nameCtrl.dispose();
//     emailCtrl.dispose();
//     passCtrl.dispose();
//     ageCtrl.dispose();
//     cityCtrl.dispose();
//     bioCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color(0xFFE91E63),
//         title: Text('Register'),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//
//               TextFormField(
//                 controller: nameCtrl,
//                 decoration: InputDecoration(labelText: 'Full Name'),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Full name is required";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 12),
//
//               TextFormField(
//                 controller: emailCtrl,
//                 keyboardType: TextInputType.emailAddress,
//                 decoration: InputDecoration(labelText: 'Email'),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Email is required";
//                   }
//                   if (!RegExp(
//                       r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
//                       .hasMatch(value.trim())) {
//                     return "Enter valid email";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 12),
//
//               TextFormField(
//                 controller: passCtrl,
//                 obscureText: true,
//                 decoration: InputDecoration(labelText: 'Password'),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Password is required";
//                   }
//                   if (value.length < 6) {
//                     return "Password must be at least 6 characters";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 12),
//
//               TextFormField(
//                 controller: ageCtrl,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(labelText: 'Age'),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Age is required";
//                   }
//                   if (int.tryParse(value) == null) {
//                     return "Enter valid number";
//                   }
//                   if (int.parse(value) < 18) {
//                     return "Minimum age must be 18";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 12),
//
//               TextFormField(
//                 controller: cityCtrl,
//                 decoration: InputDecoration(labelText: 'City'),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "City is required";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 12),
//
//               TextFormField(
//                 controller: bioCtrl,
//                 decoration: InputDecoration(labelText: 'Bio'),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Bio is required";
//                   }
//                   return null;
//                 },
//               ),
//
//               SizedBox(height: 24),
//
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xFFE91E63),
//                   ),
//                   onPressed: register,
//                   child: Text(
//                     'Register',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/database/database_helper.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final bioCtrl = TextEditingController();

  void register() async {

    if (!_formKey.currentState!.validate()) return;

    String email = emailCtrl.text.trim().toLowerCase();

    /// 🔥 Duplicate email check (simple)
    final allUsers = await DatabaseHelper.instance.getAllUsers();

    for (var u in allUsers) {
      if (u['email'].toString().toLowerCase() == email) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Email already registered")),
        );
        return;
      }
    }

    /// 🔥 Create user
    User user = User(
      name: nameCtrl.text.trim(),
      email: email,
      password: passCtrl.text.trim(),
      age: int.parse(ageCtrl.text.trim()),
      city: cityCtrl.text.trim(),
      bio: bioCtrl.text.trim(),
    );

    /// 🔥 Insert into DB
    await DatabaseHelper.instance.insertUser(user.toMap());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Registration Successful")),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    ageCtrl.dispose();
    cityCtrl.dispose();
    bioCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFE91E63),
        title: Text('Register'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: 'Full Name'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Full name is required";
                  }
                  return null;
                },
              ),

              SizedBox(height: 12),

              TextFormField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email is required";
                  }
                  if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                      .hasMatch(value.trim())) {
                    return "Enter valid email";
                  }
                  return null;
                },
              ),

              SizedBox(height: 12),

              TextFormField(
                controller: passCtrl,
                obscureText: true,
                decoration: InputDecoration(labelText: 'Password'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is required";
                  }
                  if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),

              SizedBox(height: 12),

              TextFormField(
                controller: ageCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Age'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Age is required";
                  }
                  if (int.tryParse(value) == null) {
                    return "Enter valid number";
                  }
                  if (int.parse(value) < 18) {
                    return "Minimum age must be 18";
                  }
                  return null;
                },
              ),

              SizedBox(height: 12),

              TextFormField(
                controller: cityCtrl,
                decoration: InputDecoration(labelText: 'City'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "City is required";
                  }
                  return null;
                },
              ),

              SizedBox(height: 12),

              TextFormField(
                controller: bioCtrl,
                decoration: InputDecoration(labelText: 'Bio'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Bio is required";
                  }
                  return null;
                },
              ),

              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE91E63),
                  ),
                  onPressed: register,
                  child: Text(
                    'Register',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}