import 'package:dio/dio.dart';
import 'package:larynxapp/api/loginapi.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Map<String, dynamic>>> viewHistory() async{
   try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? loginid= prefs.getInt('lid');
    Response response = await dio.get('$baseurl/history/$loginid');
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