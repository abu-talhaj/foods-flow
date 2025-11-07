import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:one_month_project/register_screen/register_apicall_service.dart';
import 'package:one_month_project/login_sereen/login_screen.dart';

class RegisterApicallService {
  Future<http.Response?> postData({
    required String name,
    required String username,
    required String lastname,
    required String email,
    required String password,
  }) async {
    String url = "https://api.zhndev.site/wp-json/base/api/auth/register";
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "username": username,
          "lastname": lastname,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.body);
        return response;
      } else {
        print("Register failed: ${response.body}");
        return response;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}

class SignUpService {
  Future<void> registerUser({
    required BuildContext context,
    required String name,
    required String username,
    required String lastname,
    required String email,
    required String password,
  }) async {
    try {
      // Api call korsi upor thake akhene
      var response = await RegisterApicallService().postData(
        name: name,
        username: username,
        lastname: lastname,
        email: email,
        password: password,
      );

      // Response check je null kina
      if (response != null) {
        var data = jsonDecode(response.body);

        if (response.statusCode == 200 || response.statusCode == 201) {
          // Token save korsi sharepreferance database
          var token = data["data"]["token"];
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString("token", token);
          print("Saved Token: $token");

          // register thik vabe hoile login page jabe

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => LoginScreen()),
          );
        } else {
          var message = data["message"] ?? "Registration Failed";
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("API Connection Failed")));
      }
    } catch (e) {
      print("Error: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Something went wrong")));
    }
  }
}
