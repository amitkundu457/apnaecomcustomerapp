import 'package:flutter/material.dart';
import 'package:com.apnaecom/View/Profile_Screen/Profile_Screen.dart';

class PaymentRefund_Screen extends StatefulWidget {
  @override
  State<PaymentRefund_Screen> createState() => _PaymentRefund_ScreenState();
}

class _PaymentRefund_ScreenState extends State<PaymentRefund_Screen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    // Set the TabController length to 2 since you only have 2 tabs
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Calculate the width and height based on the screen size
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text("MY Payment & Refund"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => Profile_Screen()));
          },
        ),
        bottom: TabBar(
          controller: _tabController,
          // Use the TabController
          labelColor: Colors.purple,
          unselectedLabelColor: Colors.black,
          indicatorColor: Colors.purple,
          tabs: [
            Tab(text: 'Transactions'),
            Tab(text: 'Payment Modes'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController, // Controller for TabBarView
        children: [
          // Transactions
          Center(child: Text("Sorry! We couldn't find any payment \n messages for you",style: TextStyle(fontSize: 20),)),
          // Payment Modes
          Center(child: Text('No payment modes saved yet',style: TextStyle(fontSize: 20),)),
        ],
      ),
    );
  }
}
