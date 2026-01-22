import 'package:flutter/material.dart';
import 'package:larynxapp/api/profileApi.dart';
import 'package:larynxapp/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'editprofile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "Your Name";
  String age = "age";
  String gender = "Your gender";
  String email = "Your email";
  String address = "Your address";
  String phone = "Your phone no.";

  Map<String, dynamic> profile = {};

  Future<Map<String, dynamic>> fetchProfile() async{
    final data = await viewProfile();
    setState(() {
      profile=data;
    });
    
    return profile;
  }

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

 

  void _refreshProfile() {
    fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity, // card takes full width
              constraints: const BoxConstraints(maxWidth: 400), // optional max width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.grey[900]!,
                    Colors.white12.withOpacity(0.3),
                    Colors.grey[850]!,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurpleAccent.withOpacity(0.3),
                    blurRadius: 15,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // wrap content
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 40),
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.person, size: 50, color: Colors.white),
                      ),
                      IconButton(onPressed: (){
                        showDialog(context: context, builder: (context) {
                          return AlertDialog(
                            backgroundColor: Colors.grey[900],
                            title: const Text('Logout', style: TextStyle(color: Colors.white),),
                            content: const Text('Are you sure you want to logout?', style: TextStyle(color: Colors.white70),),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Cancel', style: TextStyle(color: Colors.white70),),
                              ),
                              TextButton(
                                onPressed: () async {
                                  SharedPreferences prefs = await SharedPreferences.getInstance();
                                  await prefs.setBool('isLoggedIn', false);
                                  if (mounted) {
                                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginPage(),), (route)=>false);
                                  }
                                },
                                child: const Text('Logout', style: TextStyle(color: Colors.redAccent),),
                              ),
                            ],
                          );
                        },);
                      }, icon: Icon(Icons.logout, color: Colors.white38,))
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    profile['name'] ?? name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile['email'] ?? address,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 20,),
                  Text(
                    'Age: ${profile['age'].toString() ?? age}',
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile['gender'] ?? gender,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile['address'] ?? address,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    profile['phone'].toString() ?? phone,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProfilePage(
                            profile: profile,
                          ),
                        ),
                      );
                      _refreshProfile();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20))),
                    child: const Text("Edit Profile"),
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
