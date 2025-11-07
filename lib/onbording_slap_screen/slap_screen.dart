import 'package:flutter/material.dart';
import 'package:one_month_project/onbording_slap_screen/onbording_screen.dart';
import 'dart:async';

class SlapScreen extends StatefulWidget {
  const SlapScreen({super.key});

  @override
  State<SlapScreen> createState() => _SlapScreenState();
}

class _SlapScreenState extends State<SlapScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnbordingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OnbordingScreen()),
                  );
                },
                child: Container(
                  height: 200.0,
                  width: 200.0,
                  child: Image.asset("assets/images/png/f.png"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
