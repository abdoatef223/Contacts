import 'package:flutter/material.dart';
import 'package:flutterprojects/contacts/home_screen.dart';

class SplashScreen extends StatefulWidget
{
  static const String routeName = "splash";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
void initState() {
  super.initState();
  navigateToLogin();
}

  void navigateToLogin() async {
    await Future.delayed(Duration(seconds: 3));
    if (mounted) {
      Navigator.of(context).pushNamed(HomeScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff29384D),
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              "assets/images/contacts/route_logo.png",
              width: 324,
              height: 324,
            ),
          ),
        ],
      ),
    );
  }
}