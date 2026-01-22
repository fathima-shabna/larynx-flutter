import 'package:flutter/material.dart';
import 'package:larynxapp/api/profileApi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfilePage extends StatefulWidget {
  Map<String, dynamic> profile = {};
  

    EditProfilePage({
    super.key,
    required this.profile
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController ageController;
  late TextEditingController genderController;
  late TextEditingController addressController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.profile['name']);
    emailController = TextEditingController(text: widget.profile['email']);
    phoneController = TextEditingController(text: widget.profile['phone'].toString());
    ageController = TextEditingController(text: widget.profile['age'].toString());
    genderController = TextEditingController(text: widget.profile['gender']);
    addressController = TextEditingController(text: widget.profile['address']);

  }

  Future<void> _saveProfile() async {
    Map<String, dynamic> data = {
      'name': nameController.text,
      'email': emailController.text,
      'phone': int.tryParse(phoneController.text) ?? 0,
      'age': int.tryParse(ageController.text) ?? 0,
      'gender': genderController.text,
      'address': addressController.text,
    };
    await editProfile(data, context);
    

    
    Navigator.pop(context);
  }

  Widget buildTextField(String label, TextEditingController controller, {bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.grey[800]?.withOpacity(0.6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildTextField("Name", nameController, readOnly: false),
              buildTextField("Email", emailController, readOnly: true),
              buildTextField("Phone", phoneController, readOnly: false),
              buildTextField("Age", ageController, readOnly: false),
              buildTextField("Gender", genderController, readOnly: true),
              buildTextField("Address", addressController, readOnly: false),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20))),
                child: const Text(
                  "Save",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
