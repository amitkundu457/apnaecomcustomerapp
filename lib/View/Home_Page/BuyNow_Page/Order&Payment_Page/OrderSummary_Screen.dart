import 'package:flutter/material.dart';

import '../../Home_Page.dart';

class OrderSummary_Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Summary'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Confirmation Section
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 30),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Thank you for shopping with us!',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'ID: #129122749231317824',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(height: 1),

            // Delivery Details Section
            ListTile(
              leading: Icon(Icons.local_shipping, color: Colors.blue),
              title: Text('Estimated Delivery by Thursday, 1...'),
              trailing: TextButton(
                onPressed: () {},
                child: Text('TRACK ORDER', style: TextStyle(color: Colors.purple)),
              ),
            ),
            Divider(height: 1),

            // Product Details Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/Images/6jojl_1200.jpg', // Replace with the actual image URL
                    height: 60,
                    width: 60,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TANIP MENS CASUAL CHECKERED HALF...',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '₹205',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'All issue easy returns\nSize: S  •  Qty: 1',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text('Sold by: BLK STAR'),
                      Text('Free Delivery'),
                    ],
                  ),
                ],
              ),
            ),
            Divider(height: 1),
            SizedBox(height: 2,),
            Container(
              padding: EdgeInsets.only(left: 17,right: 17),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Solid By: Black Star"),
                  Text("Free Delivery"),
                ],
              ),
            ),
            SizedBox(height: 7,),
            // Congratulations Reward Section
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                width: size.width,
                padding: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF6200EA), // Dark purple
                      Color(0xFF9C27B0), // Light purple
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(17)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Congratulations!',
                      style: TextStyle(
                          color: Colors.white, // White text for better contrast
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'You have won a FREE reward',
                      style: TextStyle(color: Colors.pink), // White text
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple[200], // Darker purple for the button
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                      ),
                      child: Text('Claim Now',style: TextStyle(color: Colors.white),),
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 1),
            // Delivery Address Section
            ListTile(
              leading: Icon(Icons.location_pin, color: Colors.blue),
              title: Text('Delivery Address'),
              subtitle: Text(
                'Sonu Kumar • 9576082429\nramjanm chowk se 500 kadam Purab ki or, pakri dih road, ramjanm chowk se 500 kadam Purab ki or, saran, Bihar...',
              ),
            ),
            Divider(height: 1),

            // Continue Shopping Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home_Screen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text(
                  'Continue Shopping',
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
