import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Authencation_Page/Login_Page/Login_Screen.dart';
import 'package:com.apnaecom/View/Utils/DefaultColor.dart';
import '../../../Controller/AuthencationProvider/ForgetPasswordProvider.dart';

class ForgotPassword_Screen extends StatefulWidget {
  const ForgotPassword_Screen({super.key});

  @override
  State<ForgotPassword_Screen> createState() => _ForgotPassword_ScreenState();
}

class _ForgotPassword_ScreenState extends State<ForgotPassword_Screen> {
  final TextEditingController _emailController = TextEditingController();

  void _submitForgotPassword() async {
    final provider = Provider.of<ForgotPasswordProvider>(context, listen: false);
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter your email.")),
      );
      return;
    }

    final msg = await provider.forgotPassword(email);

    // Show the message from API
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );

    // ✅ Check for success using keyword and navigate
    if (msg.toLowerCase().contains("reset link") || msg.toLowerCase().contains("success")) {
      // Important: Delay to allow Snackbar to show before navigating
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PasswordResetSuccessScreen(email: email),
          ),
        );
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ForgotPasswordProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: screenWidth,
        height: screenHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Forgot Password", style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    "Please Enter Your Email Address. You Will Receive a Link To Create a New Password.",
                    style: TextStyle(color: Colors.black),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "Enter your Email",
                      hintText: "Enter your Email",
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  SizedBox(height: 15),
                  provider.isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                    ),
                    onPressed: _submitForgotPassword,
                    child: Text("Forgot Password", style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}






class PasswordResetSuccessScreen extends StatelessWidget {
  final String email;
  const PasswordResetSuccessScreen({required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: DefaultColor.white,
          title: Text("Reset Link Sent",
          ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.mark_email_read, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text("A password reset link has been sent to Email:", textAlign: TextAlign.center),
            SizedBox(height: 10),
            Text(email, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen())); // Go back to login or home
              },
              child: Text("Back to Login"),
            )
          ],
        ),
      ),
    );
  }
}
