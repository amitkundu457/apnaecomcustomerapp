import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class UpiPaymentGateway_Screen extends StatefulWidget {
  const UpiPaymentGateway_Screen({super.key});

  @override
  State<UpiPaymentGateway_Screen> createState() => _UpiPaymentGateway_ScreenState();
}

class _UpiPaymentGateway_ScreenState extends State<UpiPaymentGateway_Screen> {
  Razorpay razorpay = Razorpay();

  @override
  Widget build(BuildContext context) {
    final WidthScreen = MediaQuery.of(context).size.width;
    final HeightScreen = MediaQuery.of(context).size.height;

    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(
          "UpiPaymentGateway",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        width: WidthScreen,
        height: HeightScreen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: () {
                var options = {
                  'key': 'rzp_test_AgLccyM9nCHsQ7', // Razorpay Key
                  'amount': 1000,  // 10 rupees in paise
                  'name': 'Sonu Raj',
                  'description': 'short description in payment status',
                  'prefill': {
                    'contact': '9746235267',
                    'email': 'sky@testGmail.com'
                  }
                };
                razorpay.open(options);
              },
              child: Text("Pay 10 rupees"),
            )
          ],
        ),
      ),
    );
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds
    Fluttertoast.showToast(msg: "Payment succeeded: ${response.paymentId}");
  }
  void _handlePaymentError(PaymentFailureResponse response) {
    // Do something when payment fails
    Fluttertoast.showToast(
      msg: "Payment failed: ${response.message}",
      toastLength: Toast.LENGTH_LONG,
    );
  }
  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
    Fluttertoast.showToast(msg: "wallet was selected this");
  }
  @override
  void dispose() {
    razorpay.clear();  // Clear event listeners to avoid memory leaks
    super.dispose();
  }
}