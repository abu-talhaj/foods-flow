import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:one_month_project/bottom_nav_bar_screen/botton_nav_bar_screen.dart';
import 'package:one_month_project/cart_screen/cart_screen.dart';
import 'package:one_month_project/expoler_screen/explore_screen.dart';
import 'package:one_month_project/location_map_screen/live_location_screen.dart';
import 'package:one_month_project/login_sereen/login_screen.dart';
import 'package:one_month_project/onbording_slap_screen/slap_screen.dart';
import 'package:one_month_project/product_screen/product_home_screen.dart';
import 'package:one_month_project/register_screen/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SlapScreen(),
      //  home: LiveLocationScreen(),
      // home: BottonNavBarScreen(),
      // home: LoginScreen(),
    );
  }
}
