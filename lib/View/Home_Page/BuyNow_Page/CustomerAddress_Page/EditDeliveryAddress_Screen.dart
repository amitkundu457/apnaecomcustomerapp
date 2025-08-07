import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Controller/Customer_Provider/AddressProvider/UpdateAddressProvider.dart';
import '../../../Utils/DefaultColor.dart';

class EditDeliveryAddress_Screen extends StatefulWidget {
  final int addressId;
  const EditDeliveryAddress_Screen({super.key, required this.addressId});

  @override
  State<EditDeliveryAddress_Screen> createState() =>
      _EditDeliveryAddress_ScreenState();
}

class _EditDeliveryAddress_ScreenState extends State<EditDeliveryAddress_Screen> {
  final _contactController = TextEditingController();
  final _houseController = TextEditingController();
  final _roadController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _nearbyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider =
    Provider.of<EditAddressProvider>(context, listen: false);
    provider.fetchAddressById(widget.addressId).then((_) {
      final data = provider.addressData;
      _contactController.text = data['contact_number'] ?? '';
      _houseController.text = data['house_building'] ?? '';
      _roadController.text = data['road_area_colony'] ?? '';
      _pincodeController.text = data['pincode'] ?? '';
      _cityController.text = data['city'] ?? '';
      _stateController.text = data['state'] ?? '';
      _nearbyController.text = data['nearby_place'] ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EditAddressProvider>(context);
    return Scaffold(
      appBar: AppBar(
          backgroundColor: DefaultColor.mainColor,
          foregroundColor: DefaultColor.white,
          title: Text("Edit Address"),
      ),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            buildTextField(_contactController, "Contact Number"),
            buildTextField(_houseController, "House/Building"),
            buildTextField(_roadController, "Road/Area/Colony"),
            buildTextField(_pincodeController, "Pincode"),
            buildTextField(_cityController, "City"),
            buildTextField(_stateController, "State"),
            buildTextField(_nearbyController, "Nearby Place"),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: DefaultColor.mainColor,
                //padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                final error = await provider.updateAddress(
                  addressId: widget.addressId,
                  contactNumber: _contactController.text.trim(),
                  houseBuilding: _houseController.text.trim(),
                  roadAreaColony: _roadController.text.trim(),
                  pincode: _pincodeController.text.trim(),
                  city: _cityController.text.trim(),
                  state: _stateController.text.trim(),
                  nearbyPlace: _nearbyController.text.trim(),
                  latitude: '22.5', // Optional static/dynamic
                  longitude: '88.3',
                );

                if (error == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Address Updated Successfully")),
                  );
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)),
                  );
                }
              },
              child: Text("Update Address",style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),),
            )
          ],
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: hint,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
