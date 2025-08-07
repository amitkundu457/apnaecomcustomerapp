
 import 'package:flutter/material.dart';

import 'Onboarding_Screen.dart';

class Splash_Screen extends StatefulWidget {
  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> {
  @override
  void initState() {
    super.initState();

    // Navigate to the next screen after 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding_Screen()), // Replace with your next page
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade800,
      body: Center(
        child: Image.asset(
          'assets/Images/Deligo Final Logo white (1).png', // Add your logo image in the assets folder
          width: 150, // Adjust as needed
          height: 150, // Adjust as needed
        ),
      ),
    );
  }
}
