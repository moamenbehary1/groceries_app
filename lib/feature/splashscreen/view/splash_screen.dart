// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:groceries_app/feature/onbording_screen/view/onbording_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed( Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  OnbordingScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff53B175),
      body: Center(
        child: Image.asset(
          'assets/Image/Group 1.png',
          width: 267.4,
          height: 68.6,
        ),
      ),
    );
  }
}