import 'package:blinkit/screens/cart/cart.dart';
import 'package:blinkit/screens/home/home.dart';
import 'package:blinkit/screens/login/login.dart';
import 'package:flutter/material.dart';

import 'package:blinkit/screens/splash/splash.dart';


class AppRoutes {
  static Map<String, Widget Function(BuildContext)> appScreens = {
    "/": (context) => SplashScreen(),
    "/cart": (context) => CartScreen(),
    "/login": (context) => LoginScreen(),
    "/home": (context) => HomeScreen(),
  };
}
