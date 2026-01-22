import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:larynxapp/api/loginapi.dart';
import 'package:shared_preferences/shared_preferences.dart';



Future<void> sendComplaint(complaint, context) async{
   try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? loginid= prefs.getInt('lid');
    Response response = await dio.post('$baseurl/complaint/$loginid', data: {
      'complaint':complaint,
    });
    if (response.statusCode == 200 || response.statusCode ==201) {
      
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Complaint sent successfully'), duration: Duration(seconds: 3),));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Complaint sending failed'), duration: Duration(seconds: 3),));

    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error sending complaint'), duration: Duration(seconds: 3),));
  }
}

Future<List<Map<String, dynamic>>> viewComplaints() async{
   try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? loginid= prefs.getInt('lid');
    Response response = await dio.get('$baseurl/complaint/$loginid');
    print(response.data);
    if (response.statusCode == 200 || response.statusCode ==201) {
      if (response.data is List) {
        return List<Map<String, dynamic>>.from(response.data);
      } else {
        return [];
      }
    } else {
      return [];
    }
  } catch (e) {
    print(e);
  }
  return [];
}

