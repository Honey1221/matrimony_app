import 'package:flutter/material.dart';
import 'package:matrimony_app/database/database_helper.dart';
import 'package:matrimony_app/models/user_model.dart';

class UpdateProfilePage extends StatefulWidget {
  final User user;

  const UpdateProfilePage({super.key, required this.user});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {

  late TextEditingController nameCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController ageCtrl;
  late TextEditingController cityCtrl;
  late TextEditingController bioCtrl;

  @override
  void initState() {
    super.initState();

    nameCtrl = TextEditingController(text: widget.user.name);
    emailCtrl = TextEditingController(text: widget.user.email);
    ageCtrl = TextEditingController(text: widget.user.age.toString());
    cityCtrl = TextEditingController(text: widget.user.city);
    bioCtrl = TextEditingController(text: widget.user.bio);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    ageCtrl.dispose();
    cityCtrl.dispose();
    bioCtrl.dispose();
    super.dispose();
  }

  /// 🔥 UPDATE USER
  Future<void> updateUser() async {

    if (nameCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        ageCtrl.text.isEmpty ||
        cityCtrl.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final updatedData = {
      'name': nameCtrl.text,
      'email': emailCtrl.text,
      'age': int.tryParse(ageCtrl.text) ?? 0,
      'city': cityCtrl.text,
      'bio': bioCtrl.text,
    };

    await DatabaseHelper.instance.updateUser(
      updatedData,
      widget.user.id!,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated Successfully")),
    );

    Navigator.pop(context, true); // 🔥 return success
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Profile"),
        backgroundColor: const Color(0xFFE91E63),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                /// NAME
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: "Name"),
                ),

                const SizedBox(height: 15),

                /// EMAIL
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(labelText: "Email"),
                ),

                const SizedBox(height: 15),

                /// AGE
                TextField(
                  controller: ageCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Age"),
                ),

                const SizedBox(height: 15),

                /// CITY
                TextField(
                  controller: cityCtrl,
                  decoration: const InputDecoration(labelText: "City"),
                ),

                const SizedBox(height: 15),

                /// BIO
                TextField(
                  controller: bioCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: "Bio"),
                ),

                const SizedBox(height: 30),

                /// SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE91E63),
                    ),
                    onPressed: updateUser,
                    child: const Text(
                      "Update Profile",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}