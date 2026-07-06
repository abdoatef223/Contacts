import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutterprojects/contacts/home_screen.dart';
import 'package:flutterprojects/contacts/splash_screen.dart';

class MyApp4 extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Contacts",
      routes: {
        SplashScreen.routeName:(_)=>SplashScreen(),
        HomeScreen.routeName:(_)=>HomeScreen(),
      },
      initialRoute: SplashScreen.routeName,
    );
  }

}
class Contact {
  final File image;
  final String name;
  final String email;
  final String phone;

  Contact({
    required this.image,
    required this.name,
    required this.email,
    required this.phone,
  });
}