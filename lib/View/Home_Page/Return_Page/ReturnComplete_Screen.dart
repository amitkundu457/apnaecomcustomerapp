import 'package:flutter/material.dart';
import 'package:com.apnaecom/View/Home_Page/Home_Page.dart';

class ReturnComleted_Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Text('RETURN FOR #131329058629156992'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.05),
            Icon(Icons.check_circle, color: Colors.green, size: screenHeight * 0.1),
            SizedBox(height: screenHeight * 0.02),
            Text(
              "Return request submitted",
              style: TextStyle(fontSize: screenWidth * 0.05, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: screenHeight * 0.02),
            ElevatedButton(
              onPressed: () {},
              child: Text("Check Status",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.25), backgroundColor: Colors.purple,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Pickup By",
                  style: TextStyle(fontSize: screenWidth * 0.045, fontWeight: FontWeight.w600),
                ),
                Text(
                  "22 Mar",
                  style: TextStyle(fontSize: screenWidth * 0.045),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.03),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(screenHeight * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Refund Amount", style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: screenHeight * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("To be credited within 24 hours of Pickup"),
                      Text("₹289", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.account_balance, size: screenHeight * 0.025),
                          SizedBox(width: screenWidth * 0.02),
                          Text("Bank Account"),
                        ],
                      ),
                      Text("₹289", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            Container(
              width: screenWidth,
              //height: screenHeight* 0.015,
              padding: EdgeInsets.all(
                  screenHeight * 0.010,

              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, size: screenHeight * 0.025),
                      SizedBox(width: screenWidth * 0.02),
                      Text("Keep the product in unused condition",style: TextStyle(fontSize: 12),),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Row(
                    children: [
                      Icon(Icons.search, size: screenHeight * 0.025),
                      SizedBox(width: screenWidth * 0.00),
                      Text("Our agent will check the product before pickup",style: TextStyle(fontSize: 12),),
                    ],
                  ),
                ],
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home_Screen()));
              },
              child: Text("Continue Shopping", style: TextStyle(fontSize: screenWidth * 0.045,color: Colors.white)),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: screenHeight * 0.02), backgroundColor: Colors.purple,
                minimumSize: Size(double.infinity, screenHeight * 0.07),
              ),
            ),
          ],
        ),
      ),
    );
  }
}