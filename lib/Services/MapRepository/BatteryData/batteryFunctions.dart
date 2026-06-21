import 'dart:convert';

import 'package:http/http.dart';
import 'package:optiroute/Models/batteryData.dart';



class BatteryFunctions {
  
 
  static Future<BatteryDataModel> fetchBatteryData() async {
    final http = Client();
    try {
      final response = await http.get(Uri.parse('http://192.168.0.4:5000/battery'));
      print(response.body);
      final battery = BatteryDataModel.fromJson(jsonDecode(response.body));
      return battery;
    } catch (e) {
      throw Exception('Error : ${e.toString()}');
    }
  } 
  
}
