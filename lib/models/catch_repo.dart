import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:newst/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CatchRepo{
static Future<void> saveUser(UserModel user)async{
SharedPreferences prefs=await SharedPreferences.getInstance();
Map<String,dynamic> userMap={
  "email":user.email,
  "password":user.password,
};
prefs.setString("user", jsonEncode(userMap));
prefs.setBool("login", true);
}

static Future<UserModel?>? getUser()async{
  SharedPreferences prefs=await SharedPreferences.getInstance();
  String? jsonString=prefs.getString("user");
  if(jsonString==null) return null;
  Map<String,dynamic> data=jsonDecode(jsonString);
  return UserModel(email: data["email"], password: data["password"]);
}
static Future<bool> isLoggedin()async{
  SharedPreferences prefs=await SharedPreferences.getInstance();
  return prefs.getBool("login")??false;
}
static Future<bool> logOut()async{
  SharedPreferences prefs=await SharedPreferences.getInstance();
  return prefs.setBool("login", false);
}
}