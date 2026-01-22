import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:larynxapp/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

final baseurl = "http://192.168.1.107:5000";
Dio dio = Dio();
int? lid;

Future<void> login(username, password, context) async{
  try {
    Response response = await dio.post('$baseurl/userlogin', data: {
      'username':username,
      'password':password
    });
    print(response.data);
    lid= response.data['userid'];
    // print(lid);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('lid', lid!);
    prefs.setBool('isLoggedIn', true);
    if (response.statusCode == 200 || response.statusCode ==201) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomePage(),), (route)=> false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login successful'), duration: Duration(seconds: 3),));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed'), duration: Duration(seconds: 3),));

    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login error'), duration: Duration(seconds: 3),));
  }
}