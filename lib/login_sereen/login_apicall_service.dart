import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:one_month_project/bottom_nav_bar_screen/botton_nav_bar_screen.dart';
import 'package:one_month_project/product_screen/product_home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginApicallService {
  Future<http.Response?> postdata({
    required String email,
    required String password,
  }) async {
    String url = "https://api.zhndev.site/wp-json/base/api/auth/login";

    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},

        // api er problem email dile asa na but username dilam tokhon login hoilo
        body: jsonEncode({"username": email, "password": password}),
      );

      print(response.statusCode);
      print(response.body);
      return response;
    } catch (e) {
      print("Login Failed$e");
      return null;
    }
  }
}

class Loginservice {
  Future<void> User({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      var response = await LoginApicallService().postdata(
        email: email,
        password: password,
      );
      if (response != null) {
        var data = jsonDecode(response.body);

        if (response.statusCode == 200 || response.statusCode == 201) {
          if (data["data"] != null && data["data"]["token"] != null) {
            var token = data["data"]["token"];

            SharedPreferences pref = await SharedPreferences.getInstance();
            await pref.setString("token", token);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Login Successfully")));

            Get.offAll(BottonNavBarScreen());
            // Navigator.pushReplacement(
            //   context,
            //   MaterialPageRoute(builder: (_) => BottonNavBarScreen()),
            // );
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Invalid")));
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Incorrect email or password ")),
          );
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Api Failed")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Failed:$e")));
    }
  }
}
