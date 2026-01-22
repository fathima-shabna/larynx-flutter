import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:larynxapp/api/loginapi.dart';

Future<void> register(data, context) async {
  try {
    Response response = await dio.post('$baseurl/userreg', data: data);
    print(response.data);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration successful'), duration: Duration(seconds: 3)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration failed'), duration: Duration(seconds: 3)));
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration error'), duration: Duration(seconds: 3)));
  }
}