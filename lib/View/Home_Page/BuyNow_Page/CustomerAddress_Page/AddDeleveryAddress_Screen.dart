import 'package:flutter/material.dart';

import '../../../../Controller/Customer_Provider/AddressProvider/InsertAddressProvider.dart';
import '../../../Utils/DefaultColor.dart';
import 'package:provider/provider.dart';

class AddDeliveryAddress_Screen extends StatelessWidget {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _housenumber = TextEditingController();
  final _roadname = TextEditingController();
  final _pincode = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _nearplace = TextEditingController();

  void _submitForm(BuildContext context) async {
    final addressProvider = Provider.of<InsertAddressProvider>(context, listen: false);

    final addressData = {
      "contact_number": _phone.text.trim(),
      "house_building": _housenumber.text.trim(),
      "road_area_colony": _roadname.text.trim(),
      "pincode": _pincode.text.trim(),
      "city": _city.text.trim(),
      "state": _state.text.trim(),
      "nearby_place": _nearplace.text.trim(),
      "latitude": "22.5726",
      "longitude": "88.3639",
    };

    final success = await addressProvider.submitAddress(addressData);

    final snackBar = SnackBar(content: Text(addressProvider.message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);

    if (success) {
      Navigator.pop(context); // back to previous screen
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLoading = Provider.of<InsertAddressProvider>(context).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text("ADD DELIVERY ADDRESS", style: TextStyle(fontSize: 17)),
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: DefaultColor.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextField(label: "Name", controller: _name),
            SizedBox(height: 16),
            buildTextField(label: "Contact Number", controller: _phone),
            SizedBox(height: 16),
            buildTextField(label: "House No", controller: _housenumber),
            SizedBox(height: 16),
            buildTextField(label: "Road Name / Area / Colony", controller: _roadname),
            SizedBox(height: 16),
            buildTextField(label: "Pincode", controller: _pincode),
            SizedBox(height: 16),
            buildTextField(label: "City", controller: _city),
            SizedBox(height: 16),
            buildTextField(label: "State", controller: _state),
            SizedBox(height: 16),
            buildTextField(label: "Near place", controller: _nearplace),
            SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: 10),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: MaterialButton(
              onPressed: isLoading ? null : () => _submitForm(context),
              color: DefaultColor.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text('Submit', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            SizedBox(height: 2),
            TextFormField(
              controller: controller,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                suffixIcon: controller.text.isNotEmpty
                    ? Icon(Icons.check_circle, color: Colors.green)
                    : null,
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.purple),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// class AddDeliveryAddress_Screen extends StatelessWidget {
//   final _name = TextEditingController();
//   final _phone = TextEditingController();
//   final _housenumber = TextEditingController();
//   final _roadname = TextEditingController();
//   final _pincode = TextEditingController();
//   final _city = TextEditingController();
//   final _state = TextEditingController();
//   final _nearplace = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "ADD DELIVERY ADDRESS",
//           style: TextStyle(fontSize: 17,),
//         ),
//         backgroundColor: DefaultColor.mainColor,
//         foregroundColor: DefaultColor.white,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           // Horizontal padding for responsiveness
//           padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04, vertical: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Name
//               buildTextField(
//                 label: "Name",
//                 controller: _name,
//               ),
//               SizedBox(height: 16),
//
//               // Contact Number
//               buildTextField(
//                 label: "Contact Number",
//                 controller: _phone,
//               ),
//               SizedBox(height: 16),
//
//               // House No / Building Name
//               buildTextField(
//                 label: "House No",
//                 controller: _housenumber,
//               ),
//               SizedBox(height: 16),
//
//               // Road Name / Area / Colony
//               buildTextField(
//                 label: "Road Name / Area / Colony",
//                 controller: _roadname,
//               ),
//               SizedBox(height: 16),
//
//               // Pincode (using a mic icon from screenshot hint)
//               buildTextField(
//                 label: "Pincode",
//                 controller: _pincode,
//               ),
//               SizedBox(height: 16),
//
//               // City
//               buildTextField(
//                 label: "City",
//                 controller: _city,
//               ),
//               SizedBox(height: 16),
//
//               // State
//               buildTextField(
//                 label: "State",
//                 controller: _state,
//               ),
//               SizedBox(height: 16),
//
//               // Nearby Famous Place / Shop / School
//               buildTextField(
//                 label: "Near place",
//                 controller: _nearplace,
//               ),
//               SizedBox(height: 32),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           padding: EdgeInsets.symmetric(
//             horizontal: screenWidth * 0.04,
//             vertical: 10,
//           ),
//           child: SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: MaterialButton(
//               onPressed: () {
//                 // Action here
//               },
//               color: DefaultColor.mainColor,
//              // padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: const Text(
//                 'Submit',
//                 style: TextStyle(color: Colors.white, fontSize: 16),
//               ),
//             )
//
//           ),
//         ),
//       ),
//     );
//   }
//   /// A helper method to build each labeled TextFormField
//   Widget buildTextField({
//     required String label,
//     required TextEditingController controller,
//   }) {
//     return StatefulBuilder(
//       builder: (context, setState) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 2),
//             TextFormField(
//               controller: controller,
//               onChanged: (value) {
//                 setState(() {}); // Refresh widget on text change
//               },
//               decoration: InputDecoration(
//                 suffixIcon: controller.text.isNotEmpty
//                     ? Icon(Icons.check_circle, color: Colors.green)
//                     : null,
//                 contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(color: Colors.purple),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
