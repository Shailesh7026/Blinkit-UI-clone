import 'package:blinkit/constants/routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Blinkit Clone",
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: AppRoutes.appScreens,
    );
  }
}
