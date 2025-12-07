import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:one_month_project/screens/register_screen.dart';
import 'package:one_month_project/service/google_singin_firebase_service.dart';
import 'package:one_month_project/service/login_apicall_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailClt = TextEditingController();
  TextEditingController passwordClt = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    emailClt.dispose();
    passwordClt.dispose();
  }

  bool _isobscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 220.h),
              Text(
                "Login First",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Enter your email and password",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 60.h),
              TextFormField(
                controller: emailClt,
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  labelText: "Email",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.email_outlined),
                ),
              ),
              SizedBox(height: 30.h),
              TextFormField(
                obscureText: _isobscure,
                controller: passwordClt,
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isobscure = !_isobscure;
                      });
                    },
                    icon: Icon(
                      _isobscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: const EdgeInsets.only(left: 200),
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    "Forget your password",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50.h),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    Loginservice().User(
                      context: context,
                      email: emailClt.text.trim(),
                      password: passwordClt.text.trim(),
                    );
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 150.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Divider(height: 20.h, color: Colors.brown),
                  ),
                  Text("OR", style: TextStyle(fontSize: 14.0)),
                  Expanded(
                    child: Divider(height: 20.h, color: Colors.brown),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    GoogleAuthSinginService().signInWithGoogle();
                  },
                  child: Text(
                    "Continue with Google",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  // Row(
                  //   children: [
                  //     Image.asset(
                  //       "assets/images/png/google.png",
                  //       height: 40.0,
                  //       width: 40.0,
                  //     ),
                  //      SizedBox(width: 10.0),
                  //     Text(
                  //       "Continue with Google",
                  //       style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                  //     ),
                  //   ],
                  // ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(horizontal: 90.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have account?",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Sin Up",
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
