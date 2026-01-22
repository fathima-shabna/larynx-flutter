import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:larynxapp/api/loginapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> sendFeedback(feedback, context) async{
   try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? loginid= prefs.getInt('lid');
    Response response = await dio.post('$baseurl/feedback/$loginid', data: {
      'feedback':feedback,
    });
    if (response.statusCode == 200 || response.statusCode ==201) {
      
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Thank you for your feedback!'), duration: Duration(seconds: 3),));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Feedback sending failed'), duration: Duration(seconds: 3),));

    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error sending feedback'), duration: Duration(seconds: 3),));
  }
}