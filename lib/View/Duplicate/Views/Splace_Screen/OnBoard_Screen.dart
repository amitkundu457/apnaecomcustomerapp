import 'package:flutter/material.dart';

import 'Onbording_Screen3.dart';

class Onboar_Screen extends StatelessWidget {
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
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: screenHeight * 0.01,
                      left: screenWidth * 0.2,
                      child: Icon(Icons.bubble_chart, size: screenHeight * 0.1, color: Colors.red.shade100),
                    ),
                    Positioned(
                      bottom: screenHeight * 0.01,
                      right: screenWidth * 0.2,
                      child: Icon(Icons.bubble_chart, size: screenHeight * 0.1, color: Colors.red.shade100),
                    ),
                    Image.asset(
                      'assets/Images/book_Visitor.png', // Add your icon image in the assets folder
                      height: screenHeight * 0.3, // Adjust based on screen height
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.03),
                Text(
                  "Choose Your Favourite Dishes",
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
            // Pagination dots and Next button
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: screenHeight * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.circle, color: Colors.black, size: screenHeight * 0.015),
                      SizedBox(width: screenWidth * 0.02),
                      Icon(Icons.circle, color: Colors.grey, size: screenHeight * 0.015),
                      SizedBox(width: screenWidth * 0.02),
                      Icon(Icons.circle, color: Colors.grey, size: screenHeight * 0.015),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: screenHeight * 0.05),
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle next button tap
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Onboarding_Screen3()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.35, vertical: screenHeight * 0.02),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(screenHeight * 0.02),
                      ),
                    ),
                    child: Text(
                      "Next",
                      style: TextStyle(
                        fontSize: screenHeight * 0.025,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}