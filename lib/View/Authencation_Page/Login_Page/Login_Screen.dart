import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Authencation_Page/Register_Screen.dart';
import '../../../Controller/AuthencationProvider/LoginProvider.dart';
import '../../Home_Page/Home_Page.dart';
import 'ForgotPassword_Screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final authProvider = Provider.of<LoginProvider>(context);


    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: screenWidth,
          height: screenHeight,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Image(image: AssetImage("$logo)")),
                const SizedBox(height: 20),
                const Text(
                  "Login",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                // Email Field
                TextFormField(
                  controller: _emailController,
                  // onChanged: (value) {
                  //   // Regular expression to check if email is valid
                  //   isEmailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$")
                  //       .hasMatch(value);
                  // },
                  decoration: InputDecoration(
                    labelText: "Email",
                    prefixIcon: const Icon(Icons.email_outlined),
                    // suffixIcon: Icon(
                    //   isEmailValid ? Icons.check_circle : Icons.cancel,
                    //   color: isEmailValid ? Colors.green : Colors.red,
                    // ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                //Password Field
                TextField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible, // Toggle obscureText
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: _togglePasswordVisibility, // Toggle visibility
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.015),
                // Login with OTP
                // skh

                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: screenHeight * 0.07,
                  child: ElevatedButton(
                    onPressed: authProvider.isLoading
                        ? null
                        : () async {
                      bool success = await authProvider.loginUser(
                        _emailController.text,
                        _passwordController.text,
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Login Successful")),
                        );
                        print("Access Token: ${authProvider.accessToken}");
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home_Screen()));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Login Failed")),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: authProvider.isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text('LOGIN', style: TextStyle(fontSize: 18,color: Colors.white)),
                  )
                ),
                const SizedBox(height: 7),
                // Social Login
                Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Or login with social account",
                        style: TextStyle(color: Colors.black54),
                      ),
                      TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Register_Screen()));
                          }
                          ,child: Text("SignUp"),
                      )
                    ],
                  )
                ),
                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ForgotPassword_Screen()));
                    },
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("Forgot your password?",
                            style: TextStyle(color: Colors.black54)),
                        Icon(Icons.arrow_forward, color: Colors.red, size: 18),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 27),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //SocialLoginButton(imagePath: "assets/Images/google Logo.webp"),
                    const SizedBox(width: 20),
                   // SocialLoginButton(imagePath: "assets/Images/facebook_logo.png"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Social Login Button Widget
// class SocialLoginButton extends StatelessWidget {
//   final String imagePath;
//   const SocialLoginButton({required this.imagePath});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 60,
//       height: 60,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//           ),
//         ],
//       ),
//       child: Image.asset(imagePath),
//     );
//   }
// }
