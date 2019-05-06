import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class UserService {
  GlobalConfiguration cfg = GlobalConfiguration();

  SharedPreferences prefs;

  static UserService _userService;

  UserService.createInstance();

  factory UserService() {
    if (_userService == null) {
      _userService = UserService.createInstance();
    }
    return _userService;
  }

  String getUserLoginUrl(){
    return cfg.getString("baseurl") + "/UserLogin";
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    Map<String, dynamic> map = new Map();
    String basicAuth =
        'Basic ' + base64Encode(utf8.encode('$username:$password'));
    final response =
        await http.post(this.getUserLoginUrl()+ "/login", headers: {'Authorization': basicAuth});
    /*if(response.statusCode==200) {
      saveLoginDetails(response.body);
    }*/
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  register(String username, String password, String name, String mobile, String email) async{
    String basicAuth =
        'Basic ' + base64Encode(utf8.encode('$username:$password'));
    final response = await http.post(
      this.getUserLoginUrl(),
      headers: {'Authorization': basicAuth},
      body: {
        'name': name,
        'mobile': mobile,
        'email': email
      }
    );
    if(response.statusCode==201) {
      saveLoginDetails(response.body);
    }else{
      debugPrint(response.body);
    }
  }
  
  saveLoginDetails(String responseStr) async{
    final jsonResponse = json.decode(responseStr);

    try{
      prefs = await SharedPreferences.getInstance();
      prefs.setString("id", jsonResponse['id']);
      prefs.setString("name", jsonResponse['name']);
      prefs.setString("mobile", jsonResponse['mobile']);
      prefs.setString("email", jsonResponse['email']);
      prefs.setBool("isEmailVerified", jsonResponse['isEmailVerified']);
      prefs.setBool("isMobileVerified", jsonResponse['isMobileVerified']);
      prefs.setString("status", jsonResponse['status']);
      prefs.setString('token', jsonResponse['token']);
    }catch(ex){
      debugPrint(ex.toString());
    }
    printLoginDetails();
  }

  printLoginDetails(){
     debugPrint("UserId: "+prefs.getString('id'));
     debugPrint("Token: "+prefs.getString('token'));
  }

  showAlert(){

  }
}
