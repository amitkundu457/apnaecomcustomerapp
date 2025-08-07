import 'package:flutter/material.dart';
import '../../../../Utils/DefaultColor.dart';
import '../../Order_Page/MyOrder_Screen.dart';
class OrderConfirmedScreen extends StatefulWidget {
  @override
  State<OrderConfirmedScreen> createState() => _OrderConfirmedScreenState();
}

class _OrderConfirmedScreenState extends State<OrderConfirmedScreen> {
  @override
  void initState() {
    super.initState();

    // After 2 seconds, navigate to another screen (e.g., HomePage)
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              MyOrders_Screen(), // Navigate to the desired page
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: DefaultColor.mainColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circle with check icon
            Container(
              height: screenHeight * 0.15,
              width: screenHeight * 0.15,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check,
                color: Colors.green,
                size: screenHeight * 0.07,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            // Order Confirmed Text
            Text(
              'Order Confirmed!',
              style: TextStyle(
                fontSize: screenHeight * 0.035, // Responsive font size
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}