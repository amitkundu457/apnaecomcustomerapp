import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Authencation_Page/Login_Page/Login_Screen.dart';
import '../../Controller/AuthencationProvider/RegisterProvider.dart';
import '../Home_Page/Home_Page.dart';
import '../Utils/DefaultColor.dart';
import 'Map_Screen/MapScreen.dart';

class Register_Screen extends StatefulWidget {
  @override
  _Register_ScreenState createState() => _Register_ScreenState();
}

class _Register_ScreenState extends State<Register_Screen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _contactController = TextEditingController();
  // final _houseBuildingController = TextEditingController();
  // final _roadAreaColonyController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  // final _nearbyPlaceController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();
  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }
  void _registerUser() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final contactNumber = _contactController.text.trim();
    // final houseBuilding = _houseBuildingController.text.trim();
    // final roadAreaColony = _roadAreaColonyController.text.trim();
    final pincode = _pincodeController.text.trim();
    final city = _cityController.text.trim();
    final state = _stateController.text.trim();
    // final nearbyPlace = _nearbyPlaceController.text.trim();
    final latitude = double.tryParse(_latitudeController.text.trim()) ?? 0.0;
    final longitude = double.tryParse(_longitudeController.text.trim()) ?? 0.0;

    if (name.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        contactNumber.isNotEmpty &&
        // houseBuilding.isNotEmpty &&
        // roadAreaColony.isNotEmpty &&
        pincode.isNotEmpty &&
        city.isNotEmpty &&
        state.isNotEmpty){
        //&&nearbyPlace.isNotEmpty) {
      try {
        bool isRegistered = await Provider.of<RegisterProvider>(context, listen: false).registerUser(
          name: name,
          email: email,
          password: password,
          contactNumbers: contactNumber,
          // houseBuilding: houseBuilding,
          // roadAreaColony: roadAreaColony,
          pincode: pincode,
          city: city,
          state: state,
          // nearbyPlace: nearbyPlace,
          latitude: latitude,
          longitude: longitude,
        );

        if (isRegistered) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration successful!')),
          );

          await Future.delayed(Duration(milliseconds: 500)); // 👈 Wait for snackbar

          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Home_Screen()),
            );
          }
        }

      } catch (e) {
        // ❌ Show custom error from API or general error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceAll('Exception:', '').trim())),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill in all fields.')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Register', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              SizedBox(height: 30),
              _buildTextField(_nameController, 'Name', Icons.person),
              _buildTextField(_emailController, 'Email', Icons.email_outlined),
              _buildTextField(_passwordController, 'Password', Icons.lock, isPassword: true),
              _buildTextField(_contactController, 'Contact', Icons.phone, isContact: true),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Text("Fill The Current Address",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
                 IconButton(
                onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SearchLocationScreen()),
                      );
                  
                      // if (result != null) {
                      //   // Step 1: Full address
                      //   String fullAddress = result["address"].toString();
                      //
                      //   // Step 2: Extract pincode (supports 123456 or 1250-146 etc.)
                      //   final pincodeMatch = RegExp(r'\b\d{3,10}(-\d{1,6})?\b').allMatches(fullAddress).toList();
                      //   final extractedPincode = pincodeMatch.isNotEmpty ? pincodeMatch.last.group(0) ?? '' : '';
                      //
                      //   // Step 3: Split address by commas
                      //   List<String> addressParts = fullAddress.split(',').map((e) => e.trim()).toList();
                      //   // Step 4: Remove part that contains the pincode
                      //   addressParts.removeWhere((e) => e.contains(extractedPincode));
                      //
                      //   // Step 5: Country = last part
                      //   String country = addressParts.isNotEmpty ? addressParts.last : '';
                      //
                      //   // Step 6: State = second last, but only first 1–2 words (ignore numbers)
                      //   String rawState = addressParts.length >= 2 ? addressParts[addressParts.length - 2] : '';
                      //   String state = rawState.split(' ').where((e) => !RegExp(r'\d').hasMatch(e)).take(2).join(' ');
                      //
                      //   // Step 7: City = third last (remove digit-based text like "1250 Lisboa")
                      //   String rawCity = addressParts.length >= 3 ? addressParts[addressParts.length - 3] : '';
                      //   String city = rawCity.split(' ').where((e) => !RegExp(r'\d').hasMatch(e)).join(' ');
                      //
                      //   // Step 8: Set all values
                      //   setState(() {
                      //     //_addressController.text = fullAddress;
                      //     _latitudeController.text = result["latitude"]?.toString() ?? '';
                      //     _longitudeController.text = result["longitude"]?.toString() ?? '';
                      //     _nearbyPlaceController.text = result["nearbyPlace"] ?? '';
                      //     _pincodeController.text = extractedPincode;
                      //     _cityController.text = city;
                      //     _stateController.text = state;
                      //    // _contaryController.text = country;
                      //   });
                      // }
                      // this code is right it's ok
                      if (result != null) {
                        // Step 1: Full address
                        String fullAddress = result["address"].toString();
                  
                        // Step 2: Extract pincode (support hyphen, 3–10 digits + optional dash)
                        final pincodeMatch = RegExp(r'\b\d{3,10}(-\d{1,6})?\b').allMatches(fullAddress).toList();
                        final extractedPincode = pincodeMatch.isNotEmpty ? pincodeMatch.last.group(0) ?? '' : '';
                  
                        // Step 3: Split address by commas
                        List<String> addressParts = fullAddress.split(',').map((e) => e.trim()).toList();
                  
                        // Step 4: Remove part that contains the pincode
                        addressParts.removeWhere((e) => e.contains(extractedPincode));
                  
                        // Step 5: Safely extract state (second last) and country (last)
                        String country = addressParts.isNotEmpty ? addressParts.last : '';
                        String state = addressParts.length >= 2 ? addressParts[addressParts.length - 2] : '';
                  
                        // Step 6: Extract city: try to get 3rd last, else empty
                        String city = addressParts.length >= 3 ? addressParts[addressParts.length - 3] : '';
                  
                        // Step 7: Set controllers
                        setState(() {
                         // _addressController.text = fullAddress;
                          _latitudeController.text = result["latitude"]?.toString() ?? '';
                          _longitudeController.text = result["longitude"]?.toString() ?? '';
                          //_nearbyPlaceController.text = result["nearbyPlace"] ?? '';
                          _pincodeController.text = extractedPincode;
                          _cityController.text = city;
                          _stateController.text = state;
                          //_contaryController.text = country;
                        });
                      }
                  
                  
                  
                      if (result != null) {
                        // Step 1: Extract full address
                        String fullAddress = result["address"].toString();
                  
                        // Step 2: Extract pincode (before removing it from address)
                        final match = RegExp(r'\b\d{4,10}\b').firstMatch(fullAddress);
                        final extractedPincode = match != null ? match.group(0)?.trim() ?? '' : '';
                  
                        // Step 3: Remove pincode from address string
                        fullAddress = fullAddress.replaceAll(RegExp(r'\b\d{6}\b'), '').trim();
                  
                        // Step 4: Split cleaned address
                        final parts = fullAddress.split(',').map((e) => e.trim()).toList();
                  
                        // Step 5: Initialize
                        String city = '';
                        String state = '';
                        String country = '';
                  
                        // Step 6: Safe extraction
                        if (parts.isNotEmpty) {
                          country = parts.last;
                          if (parts.length >= 2) {
                            state = parts[parts.length - 2];
                          }
                          if (parts.length >= 3) {
                            city = parts[parts.length - 3];
                          }
                        }
                        // Step 8: Set text fields
                        setState(() {
                         // _addressController.text = result["address"] ?? '';
                          _latitudeController.text = result["latitude"]?.toString() ?? '';
                          _longitudeController.text = result["longitude"]?.toString() ?? '';
                         // _nearbyPlaceController.text = result["nearbyPlace"] ?? '';
                          _pincodeController.text = extractedPincode;
                          _cityController.text = city;
                          _stateController.text = state;
                          //_contaryController.text = country;
                        });
                      }
                    },
                    //controller: _addressController,
                    // decoration: InputDecoration(
                    //   labelText: 'Address Line',
                    //   border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    icon: Icon(Icons.my_location_outlined,color: DefaultColor.mainColor,)
                     ),
                ],
              ),
             // _buildTextField(_houseBuildingController, 'House Building', Icons.home),
              //_buildTextField(_roadAreaColonyController, 'Road/Area/Colony', Icons.location_city),
              _buildTextField(_pincodeController, 'Pin Code', Icons.pin_drop, isPincode: true),
              _buildTextField(_cityController, 'City', Icons.location_city),
              _buildTextField(_stateController, 'State', Icons.map),
             // _buildTextField(_nearbyPlaceController, 'Nearby Place', Icons.place),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _registerUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('SIGN UP', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
              Row(
                children: [
                  Text("If you already have an account, please "),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                    },
                    child: Text("Login"),
                  ),
                ],
              ),
              SizedBox(height: 17),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon, {
        bool isPassword = false,
        bool isPincode = false,
        bool isContact = false,
      }) {
    // Decide input type
    final keyboardType =
    (isContact || isPincode) ? TextInputType.number : TextInputType.text;

    // Build input formatter list
    final List<TextInputFormatter> formatters = [];
    if (isContact || isPincode) {
      formatters.add(FilteringTextInputFormatter.digitsOnly);
      if (isContact) formatters.add(LengthLimitingTextInputFormatter(10));
      if (isPincode) formatters.add(LengthLimitingTextInputFormatter(6));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !_isPasswordVisible,
        keyboardType: keyboardType,
        inputFormatters: formatters,
        decoration: InputDecoration(
          labelText: label,
          counterText: "", // Hide counter
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: Icon(icon),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
            onPressed: _togglePasswordVisibility,
          )
              : null,
        ),
      ),
    );
  }
}
///Social media authencation ok
// Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//     SocialLoginButton(
//         imagePath: "assets/Images/google Logo.webp"),
//     const SizedBox(width: 20),
//     SocialLoginButton(
//         imagePath: "assets/Images/facebook_logo.png"),
//   ],
// ),
// class SocialLoginButton extends StatelessWidget {
//   final String imagePath;
//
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

