import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:larynxapp/api/loginapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Map<String, dynamic>> viewProfile() async{
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? loginid= prefs.getInt('lid');
      Response response = await dio.get('$baseurl/profile/$loginid');
      print(response.data);
      if (response.statusCode == 200 || response.statusCode ==201) {
        if (response.data is Map<String, dynamic>) {
          return response.data;
        } else {
          return {};
        }
      } else {
        return {};
      }
    } catch (e) {
      print(e);
    }
    return {};
}

Future<void> editProfile(data, context) async{
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? loginid= prefs.getInt('lid');
      Response response = await dio.put('$baseurl/profile/$loginid', data: data);
      if (response.statusCode == 200 || response.statusCode ==201) {
        
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile updated successfully'), duration: Duration(seconds: 3),));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile update failed'), duration: Duration(seconds: 3),));
  
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error updating profile'), duration: Duration(seconds: 3),));
    }
}