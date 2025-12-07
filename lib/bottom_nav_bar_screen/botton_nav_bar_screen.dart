import 'package:flutter/material.dart';
import 'package:one_month_project/screens/account_screen.dart';
import 'package:one_month_project/screens/cart_screen.dart';
import 'package:one_month_project/screens/explore_screen.dart';
import 'package:one_month_project/screens/favourite_screen.dart';
import 'package:one_month_project/screens/product_home_screen.dart';

class BottonNavBarScreen extends StatefulWidget {
  const BottonNavBarScreen({super.key});

  @override
  State<BottonNavBarScreen> createState() => _BottonNavBarScreenState();
}

class _BottonNavBarScreenState extends State<BottonNavBarScreen> {
  int currentIndex = 0;
  final List<Widget> screen = [
    ProductHomeScreen(),
    ExploreScreen(),
    CartScreen(),
    FavouriteScreen(),
    AccountScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.redAccent[400],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,

        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "store"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favourite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "person"),
        ],
      ),
      body: screen[currentIndex],
    );
  }
}
