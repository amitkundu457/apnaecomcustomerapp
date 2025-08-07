import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Controller/AuthencationProvider/SplaceProvider.dart';
import '../../Apps_Logo/ImageUrl.dart';
import '../Login_Page/Login_Screen.dart';
import '../Register_Screen.dart';
import '../../Home_Page/Home_Page.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () async {
      // Check if the user is already logged in
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? accessToken = prefs.getString('access_token');

      if (accessToken != null) {
        // User is already logged in, navigate to Home Screen
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (context) => Home_Screen(),
        ));
      } else {
        // Check registration status
        Provider.of<SplaceProvider>(context, listen: false).checkIfRegistered().then((_) {
          _navigateBasedOnRegistration();
        });
      }
    });
  }

  void _navigateBasedOnRegistration() {
    final authProvider = Provider.of<SplaceProvider>(context, listen: false);
    if (authProvider.isRegistered) {
      // User registered, go to Login Screen
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) =>  Register_Screen(),
      ));
    } else {
      // User not registered, go to Register Screen
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) =>LoginScreen(),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("$logo",width: 100,height: 120,),
            // Icon(
            //   Icons.shopping_cart, // App Icon
            //   size: 100.0,
            //   color: Colors.blue,
            // ),
            SizedBox(height: 20.0),
            Text(
              'APNA ECOM', // App Name
              style: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
