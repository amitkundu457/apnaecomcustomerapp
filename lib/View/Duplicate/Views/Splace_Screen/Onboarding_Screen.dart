 import 'package:flutter/material.dart';

import 'OnBoard_Screen.dart';

class Onboarding_Screen extends StatefulWidget {
  @override
  State<Onboarding_Screen> createState() => _Onboarding_ScreenState();
}

class _Onboarding_ScreenState extends State<Onboarding_Screen> {
  @override
  void initState() {
    super.initState();

    // Navigate to the next screen after 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboar_Screen()), // Replace with your next page
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top navigation (back and skip buttons)
            Padding(
              padding: EdgeInsets.only(top: screenHeight * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_back_ios, color: Colors.red, size: screenHeight * 0.03),
                  Text("Skip", style: TextStyle(color: Colors.red, fontSize: screenHeight * 0.025)),
                  Icon(Icons.arrow_forward_ios, color: Colors.red, size: screenHeight * 0.03),
                ],
              ),
            ),
            // Icon and text section
            Column(
              children: [
                Image.asset(
                  'assets/Images/Restaurant_Cutlery_Symbol_Of.png', // Add your icon image in the assets folder
                  height: screenHeight * 0.3, // Adjust based on screen height
                ),
                SizedBox(height: screenHeight * 0.03),
                Text(
                  "Search Restaurants",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: screenHeight * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  "Discover top restaurants, browse menus, order online, "
                      "and get exclusive deals—all in one app! Enjoy seamless dining "
                      "experiences at your fingertips.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: screenHeight * 0.02,
                  ),
                ),
              ],
            ),
            // Pagination dots
            Padding(
              padding: EdgeInsets.only(bottom: screenHeight * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.circle, color: Colors.grey, size: screenHeight * 0.015),
                  SizedBox(width: screenWidth * 0.02),
                  Icon(Icons.circle, color: Colors.black, size: screenHeight * 0.015),
                  SizedBox(width: screenWidth * 0.02),
                  Icon(Icons.circle, color: Colors.grey, size: screenHeight * 0.015),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}