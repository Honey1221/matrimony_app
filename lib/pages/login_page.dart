// // // Email: admin@admin.com
// // // Password: admin123
// // import 'package:flutter/material.dart';
// // import 'package:matrimony_app/models/user_model.dart';
// // import 'package:matrimony_app/pages/home_page.dart';
// // import 'package:matrimony_app/pages/register_page.dart';
// // import 'package:matrimony_app/pages/admin_page.dart';
// //
// // class LoginPage extends StatefulWidget {
// //   const LoginPage({super.key});
// //
// //   @override
// //   State<LoginPage> createState() => _LoginPageState();
// // }
// //
// // class _LoginPageState extends State<LoginPage> {
// //
// //   final _formKey = GlobalKey<FormState>();
// //
// //   final emailCtrl = TextEditingController();
// //   final passCtrl = TextEditingController();
// //
// //   void login() {
// //
// //     if (!_formKey.currentState!.validate()) return;
// //
// //     String email = emailCtrl.text.trim().toLowerCase();
// //     String password = passCtrl.text.trim();
// //
// //     /// Admin Login
// //     if (email == 'admin@admin.com') {
// //       if (password == 'admin123') {
// //         Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(builder: (_) => AdminPage()),
// //               (route) => false,
// //         );
// //       } else {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text('Wrong admin password')),
// //         );
// //       }
// //       return;
// //     }
// //
// //     /// User Login
// //     for (var u in users) {
// //       if (u.email.trim().toLowerCase() == email &&
// //           u.password.trim() == password) {
// //         Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(
// //             builder: (_) => HomePage(currentUser: u),
// //           ),
// //               (route) => false,
// //         );
// //         return;
// //       }
// //     }
// //
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text('Invalid login credentials')),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     emailCtrl.dispose();
// //     passCtrl.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Padding(
// //         padding: EdgeInsets.all(24),
// //         child: Center(
// //           child: SingleChildScrollView(
// //             child: Form(
// //               key: _formKey,
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //
// //                   Icon(Icons.favorite,
// //                       size: 70, color: Color(0xFFE91E63)),
// //
// //                   SizedBox(height: 16),
// //
// //                   Text(
// //                     'Marriage Bureau',
// //                     style: TextStyle(
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.bold),
// //                   ),
// //
// //                   SizedBox(height: 30),
// //
// //                   /// Email Field
// //                   TextFormField(
// //                     controller: emailCtrl,
// //                     keyboardType: TextInputType.emailAddress,
// //                     decoration: InputDecoration(
// //                       labelText: 'Email',
// //                     ),
// //                     validator: (value) {
// //                       if (value == null || value.trim().isEmpty) {
// //                         return "Email is required";
// //                       }
// //                       if (!RegExp(
// //                           r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
// //                           .hasMatch(value.trim())) {
// //                         return "Enter valid email";
// //                       }
// //                       return null;
// //                     },
// //                   ),
// //
// //                   SizedBox(height: 14),
// //
// //                   /// Password Field
// //                   TextFormField(
// //                     controller: passCtrl,
// //                     obscureText: true,
// //                     decoration: InputDecoration(
// //                       labelText: 'Password',
// //                     ),
// //                     validator: (value) {
// //                       if (value == null || value.isEmpty) {
// //                         return "Password is required";
// //                       }
// //                       if (value.length < 6) {
// //                         return "Password must be at least 6 characters";
// //                       }
// //                       return null;
// //                     },
// //                   ),
// //
// //                   SizedBox(height: 24),
// //
// //                   /// Login Button
// //                   SizedBox(
// //                     width: double.infinity,
// //                     height: 50,
// //                     child: ElevatedButton(
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Color(0xFFE91E63),
// //                       ),
// //                       onPressed: login,
// //                       child: Text(
// //                         'Login',
// //                         style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 16),
// //                       ),
// //                     ),
// //                   ),
// //
// //                   SizedBox(height: 10),
// //
// //                   TextButton(
// //                     onPressed: () {
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                             builder: (_) => RegisterPage()),
// //                       );
// //                     },
// //                     child: Text(
// //                       'Don’t have an account? Register',
// //                       style:
// //                       TextStyle(color: Color(0xFFE91E63)),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// // Email: admin@admin.com
// // Password: admin123
// import 'package:flutter/material.dart';
// import 'package:matrimony_app/models/user_model.dart';
// import 'package:matrimony_app/pages/home_page.dart';
// import 'package:matrimony_app/pages/register_page.dart';
// import 'package:matrimony_app/pages/admin_page.dart';
// import 'package:matrimony_app/database/database_helper.dart';
//
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//
//   final _formKey = GlobalKey<FormState>();
//
//   final emailCtrl = TextEditingController();
//   final passCtrl = TextEditingController();
//
//   void login() async {
//
//     if (!_formKey.currentState!.validate()) return;
//
//     String email = emailCtrl.text.trim().toLowerCase();
//     String password = passCtrl.text.trim();
//
//     /// 🔥 Admin Login (same as before)
//     if (email == 'admin@admin.com') {
//       if (password == 'admin123') {
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (_) => AdminPage()),
//               (route) => false,
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Wrong admin password')),
//         );
//       }
//       return;
//     }
//
//     /// 🔥 USER LOGIN FROM DATABASE
//     final result = await DatabaseHelper.instance.login(email, password);
//
//     if (result != null) {
//       User user = User.fromMap(result);
//
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (_) => HomePage(currentUser: user),
//         ),
//             (route) => false,
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Invalid login credentials')),
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     emailCtrl.dispose();
//     passCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: EdgeInsets.all(24),
//         child: Center(
//           child: SingleChildScrollView(
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//
//                   Icon(Icons.favorite,
//                       size: 70, color: Color(0xFFE91E63)),
//
//                   SizedBox(height: 16),
//
//                   Text(
//                     'Marriage Bureau',
//                     style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold),
//                   ),
//
//                   SizedBox(height: 30),
//
//                   /// Email Field
//                   TextFormField(
//                     controller: emailCtrl,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: InputDecoration(
//                       labelText: 'Email',
//                     ),
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return "Email is required";
//                       }
//                       if (!RegExp(
//                           r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
//                           .hasMatch(value.trim())) {
//                         return "Enter valid email";
//                       }
//                       return null;
//                     },
//                   ),
//
//                   SizedBox(height: 14),
//
//                   /// Password Field
//                   TextFormField(
//                     controller: passCtrl,
//                     obscureText: true,
//                     decoration: InputDecoration(
//                       labelText: 'Password',
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return "Password is required";
//                       }
//                       if (value.length < 6) {
//                         return "Password must be at least 6 characters";
//                       }
//                       return null;
//                     },
//                   ),
//
//                   SizedBox(height: 24),
//
//                   /// Login Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color(0xFFE91E63),
//                       ),
//                       onPressed: login,
//                       child: Text(
//                         'Login',
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16),
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 10),
//
//                   TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (_) => RegisterPage()),
//                       );
//                     },
//                     child: Text(
//                       'Don’t have an account? Register',
//                       style:
//                       TextStyle(color: Color(0xFFE91E63)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// Email: admin@admin.com
// Password: admin123
import 'package:flutter/material.dart';
import 'package:matrimony_app/models/user_model.dart';
import 'package:matrimony_app/pages/admin_dashboard_page.dart';
import 'package:matrimony_app/pages/home_page.dart';
import 'package:matrimony_app/pages/register_page.dart';
import 'package:matrimony_app/database/database_helper.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();

  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  void login() async {

    if (!_formKey.currentState!.validate()) return;

    String email = emailCtrl.text.trim().toLowerCase();
    String password = passCtrl.text.trim();

    /// ✅ ADMIN LOGIN
    if (email == 'admin@admin.com') {
      if (password == 'admin123') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AdminDashboardPage(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Wrong admin password')),
        );
      }
      return;
    }

    /// ✅ USER LOGIN FROM DATABASE
    final result = await DatabaseHelper.instance.login(email, password);

    if (result != null && result.isNotEmpty) {
      User user = User.fromMap(result);

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(currentUser: user),
        ),
            (route) => false,
      );
    } else {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid login credentials')),
      );
    }
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Icon(Icons.favorite,
                      size: 70, color: Color(0xFFE91E63)),

                  SizedBox(height: 16),

                  Text(
                    'Marriage Bureau',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 30),

                  /// Email Field
                  TextFormField(
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                    ),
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

                  SizedBox(height: 14),

                  /// Password Field
                  TextFormField(
                    controller: passCtrl,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                    ),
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

                  SizedBox(height: 24),

                  /// Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFE91E63),
                      ),
                      onPressed: login,
                      child: Text(
                        'Login',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => RegisterPage()),
                      );
                    },
                    child: Text(
                      'Don’t have an account? Register',
                      style:
                      TextStyle(color: Color(0xFFE91E63)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}