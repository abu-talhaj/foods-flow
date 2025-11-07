import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:one_month_project/login_sereen/login_screen.dart';
import 'package:one_month_project/register_screen/register_apicall_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameClt = TextEditingController();
  TextEditingController usernameClt = TextEditingController();
  TextEditingController lastnameClt = TextEditingController();
  TextEditingController emailClt = TextEditingController();
  TextEditingController passwordClt = TextEditingController();

  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.grey,
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 70.0),
              Text(
                "Sin UP",
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                "Enter your credentials to continue",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 80.0),
              TextFormField(
                controller: nameClt,
                decoration: InputDecoration(
                  labelText: "Full Name",
                  hintText: "Enter your name",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.text_snippet_outlined),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: usernameClt,
                decoration: InputDecoration(
                  labelText: "Summer Name",
                  hintText: "Enter your name",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.text_snippet_outlined),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: lastnameClt,
                decoration: InputDecoration(
                  labelText: "Last Name",
                  hintText: "Enter your name",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.text_snippet_outlined),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: emailClt,
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "Enter your name",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                obscureText: isObscure,
                controller: passwordClt,
                decoration: InputDecoration(
                  labelText: "Password",
                  hintText: "Enter your name",
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                    icon: Icon(
                      isObscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.0),
              Row(
                children: [
                  Text(
                    "By continuing you agree to our?",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Terms of service",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.0),
              Row(
                children: [
                  Text(
                    "and",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Privacy Policy",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.0),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    SignUpService().registerUser(
                      context: context,
                      name: nameClt.text,
                      username: usernameClt.text,
                      lastname: lastnameClt.text,
                      email: emailClt.text,
                      password: passwordClt.text,
                    );
                  },

                  // onPressed: () async {
                  //   try {
                  //     //registerapiservice thake postData call korsi
                  //     var response = await RegisterApicallService().postData(
                  //       name: nameClt.text,
                  //       username: usernameClt.text,
                  //       lastname: lastnameClt.text,
                  //       email: emailClt.text,
                  //       password: passwordClt.text,
                  //     );
                  //
                  //     // nul check korsi akhane response
                  //     if (response != null) {
                  //       print(response.statusCode);
                  //       print(response.body);
                  //
                  //       var data = jsonDecode(response.body);
                  //
                  //       if (response.statusCode == 200 ||
                  //           response.statusCode == 201) {
                  //
                  //         var token = data["data"]["token"];
                  //         SharedPreferences per =
                  //         await SharedPreferences.getInstance();
                  //         await per.setString("token", token);
                  //         print(token);
                  //
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) => LoginScreen(),
                  //           ),
                  //         );
                  //       }
                  //       //api and user type data statuscode thik na thake tokhon ata dekhaibo
                  //       // r jodi thik thake taile login screen jabe
                  //       else {
                  //         ScaffoldMessenger.of(
                  //           context,
                  //         ).showSnackBar(SnackBar(content: Text("Failed")));
                  //       }
                  //     }
                  //     //api thik vabe cal na hole ai sms ui te dibe
                  //     else {
                  //       ScaffoldMessenger.of(
                  //         context,
                  //       ).showSnackBar(SnackBar(content: Text("Api Failed")));
                  //     }
                  //   } catch (e) {
                  //     print("Wrong:$e");
                  //   }
                  //
                  // },
                  child: Text(
                    "Sing Up",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 140.0),
                  ),
                ),
              ),
              SizedBox(height: 30.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10.0),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "login now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
