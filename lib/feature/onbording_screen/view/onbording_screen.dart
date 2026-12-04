import 'package:flutter/material.dart';
import 'package:groceries_app/feature/auth_screen/view/login_screen.dart';
import 'package:groceries_app/feature/auth_screen/widget/button_widget.dart';

class OnbordingScreen extends StatelessWidget {
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Image/8140 1.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 485.40),
            Image(
              height: 56.36,
              width: 48.47,
              image: AssetImage('assets/Image/Vector8888.png')),
            SizedBox(height: 35.66),
            Text(
              'Welcome\nto our store',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                fontFamily: 'Georgia',
                letterSpacing: 1.2,
                height: 1.25,
              ),
            ),
            SizedBox(height: 9),
            Text(
              'Get your groceries in as fast as one hour',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white70,
                letterSpacing: 0.2,
                height: 1.4,
              ),
            ),
            SizedBox(height: 45),
            ButtonWidget(
              text: 'Get Started',
              ontap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
            SizedBox(height: 53.84),
          ],
        ),
      ),
    );
  }
}
