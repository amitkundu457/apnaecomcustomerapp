import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:com.apnaecom/View/Home_Page/AddToCard/Cart_Screen.dart';
import 'package:com.apnaecom/View/Home_Page/Home_Page.dart';
import 'package:com.apnaecom/View/Authencation_Page/Login_Page/Login_Screen.dart';
import 'package:com.apnaecom/View/Profile_Screen/PrivacyPolicy_Screen.dart';
import 'package:com.apnaecom/View/Profile_Screen/ReturnPolicy.dart';
import 'package:com.apnaecom/View/Profile_Screen/Wishlist_Screen.dart';
import 'package:com.apnaecom/View/Profile_Screen/payment&Refund_Screen.dart';
import 'package:com.apnaecom/View/Utils/DefaultColor.dart';

import '../../Controller/AuthencationProvider/LoginProvider.dart';
import '../../Controller/ProfileProvider/EditProfileProvider.dart';
import 'BankUPIDetails_Screen.dart';
import 'EditProfile_Screen.dart';
import 'HelpCenter_Screen.dart';

class Profile_Screen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<Profile_Screen> {
  bool _isLoggingOut = false; // State variable for logout spinner

  @override
  void initState() {
    super.initState();
    // Call fetchProfile() on initialization
    Future.delayed(Duration.zero, () {
      Provider.of<EditProfileProvider>(context, listen: false).fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final LlogoutProvider = Provider.of<LoginProvider>(context);
    final provider = Provider.of<EditProfileProvider>(context);
    final profile = provider.profileData;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home_Screen()));
            },
            icon: Icon(Icons.arrow_back_ios_new)),
        title: Text("ACCOUNT"),
        actions: [
          //Icon(Icons.search),
          SizedBox(width: 10),
          Stack(
            children: [
              IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart_Screen()));
              }, icon: Icon(Icons.shopping_cart),),
              // Positioned(
              //   right: 0,
              //   child: CircleAvatar(
              //     radius: 8,
              //     backgroundColor: Colors.purple,
              //     child: Text(
              //       '3',
              //       style: TextStyle(fontSize: 12, color: Colors.white),
              //     ),
              //   ),
              // ),
            ],
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius:37,
                     backgroundImage: AssetImage("assets/Images/th.jpg"),
          //         backgroundImage: NetworkImage('$ImageUrl${profile['image']}'),
                  ),
                  SizedBox(width: 10),
                 // SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile['name']??'',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        profile['email'] ?? '',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>EditProfileScreen()));
                    },
                    icon: Icon(Icons.edit, size: 20,),
                  ),

                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCard("Help Centre", Icons.call, context),
                ],
              ),
              SizedBox(height: 20),
              // Divider(),
              // _buildSectionTitle("My Payments"),
              // _buildListTile("Bank & UPI Details", Icons.account_balance_wallet),
              // _buildListTile("Payment & Refund", Icons.payment),
              SizedBox(height: 20),
              _buildSectionTitle("My Activity"),
              _buildListTile("Wishlisted Products", Icons.favorite, color: Colors.red),
              //_buildListTile("Shared Products", Icons.share, color: Colors.purple),
              SizedBox(height: 20),
              // Adding "Others" section as per the screenshot
              _buildSectionTitle("Others"),
              _buildListTile("Rate Apna Shop", Icons.star, color: Colors.orange),
              //_buildListTile("Apna Balance", Icons.balance_sharp, color: Colors.green),
               _buildListTile("privacy policy", Icons.privacy_tip, color: Colors.orange),
               _buildListTile("Return policy", Icons.assignment_return, color: DefaultColor.mainColor),
              Divider(),
              _buildListTile("Logout", Icons.logout),
              Divider(
                color: Colors.black,
              ),
              // Adding Image and Text at the Bottom
              SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Text(
                      "App Version: 3.29.0, (ok)",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String title, IconData icon, BuildContext context) {
    return InkWell(
      onTap: () {
        if (title == 'Help Centre') {
           Navigator.push(context, MaterialPageRoute(builder: (context)=>CustomerHelp_Screen()));
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: Colors.blue),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon, {Color color = Colors.black, bool isNew = false}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      trailing: Column(
        children: [
          title == "Logout" && _isLoggingOut // Show spinner if logging out
              ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
            ),
          )
              : isNew
              ? Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text("New", style: TextStyle(color: Colors.blue)),
          )
              : Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ),
        ],
      ),
      onTap: () {
        if (title == 'Logout') {
          _showLogoutDialog(context);
        }
        else if(title == 'Wishlisted Products'){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>WishlistScreen()));
        }
        // else if(title == 'Bank & UPI Details'){
        //   Navigator.push(context, MaterialPageRoute(builder: (context)=>BankUPIDetails_Screen()));
        // }
        // else if(title == 'Payment & Refund'){
        //   Navigator.push(context, MaterialPageRoute(builder: (context)=>PaymentRefund_Screen()));
        // }
        else if(title == 'privacy policy'){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Privacypolicy_Screen()));
        }
        else if(title == 'Return policy'){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ReturnPolicy_Screen()));
        }
        // else if (title == 'Shared Products') {
        //   Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //       builder: (context) => WishlistScreen(initialTabIndex: 0,), // Shared tab
        //     ),
        //   );
        // }
        else if(title == 'Rate Apna Shop'){
          showRatingBottomSheet(context);
        }

      },
    );
  }
//LogOut Ka Dialog wale code hai
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout Confirmation'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop(); // Close the dialog
              setState(() {
                _isLoggingOut = true; // Start showing spinner
              });

              // Call the logout function from the provider and check the result
              bool logoutSuccess = await Provider.of<LoginProvider>(context, listen: false).logout();

              setState(() {
                _isLoggingOut = false; // Stop showing spinner
              });

              if (logoutSuccess) {
                // Show a success toast if logout was successful
                Fluttertoast.showToast(
                  msg: "Logout Successful",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  timeInSecForIosWeb: 1,
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );

                // Redirect to the login screen
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
              } else {
                // Show a failure toast if something went wrong
                Fluttertoast.showToast(
                  msg: "Logout Failed",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  timeInSecForIosWeb: 1,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );
              }
            },
            child: Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
  //Rating ka Dialog wale code hai
  void showRatingBottomSheet(BuildContext context) {
    double rating = 0;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Would you like to rate us on Play Store?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Your feedback helps us make your experience better'),
              SizedBox(height: 16),
              RatingBar(
                onRatingSelected: (value) {
                  rating = value;
                },
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the bottom sheet
                    },
                    child: Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      print("Selected Rating: $rating");
                      Navigator.of(context).pop(); // Close and save the rating
                    },
                    child: Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class RatingBar extends StatefulWidget {
  final Function(double) onRatingSelected;

  RatingBar({required this.onRatingSelected});

  @override
  _RatingBarState createState() => _RatingBarState();
}

class _RatingBarState extends State<RatingBar> {
  double _currentRating = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < _currentRating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 40,
          ),
          onPressed: () {
            setState(() {
              _currentRating = index + 1.0;
            });
            widget.onRatingSelected(_currentRating);
          },
        );
      }),
    );
  }
}



