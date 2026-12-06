import 'package:flutter/material.dart';
import 'package:grocery_app/account_screen.dart';
import 'package:grocery_app/beverages_screen.dart';
import 'package:grocery_app/bottom_nav_bar_screen.dart';
import 'package:grocery_app/cart_screen.dart';
import 'package:grocery_app/filters_screen.dart';
import 'package:grocery_app/search_screen.dart';
import 'package:grocery_app/favorites_screen.dart';
import 'package:grocery_app/login_screen.dart';
import 'package:grocery_app/product_model.dart';
import 'package:grocery_app/signup_screen.dart';
import 'package:grocery_app/splash_screen.dart';
import 'package:grocery_app/welcome_screen.dart';

class GroceryApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: BottomNavBarScreen());
  }
}
