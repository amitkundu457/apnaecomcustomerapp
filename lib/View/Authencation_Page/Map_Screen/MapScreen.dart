
import 'package:flutter/material.dart';
import 'package:flutter_google_maps_webservices/places.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:com.apnaecom/View/Utils/DefaultColor.dart';

class SearchLocationScreen extends StatefulWidget {
  @override
  _SearchLocationScreenState createState() => _SearchLocationScreenState();
}

class _SearchLocationScreenState extends State<SearchLocationScreen> {
  final TextEditingController _controller = TextEditingController();
  final places = GoogleMapsPlaces(apiKey: 'AIzaSyDYqeQ__gEJxce30Gjg6a_6Ql3IkupjKds');

  String? selectedAddress = '';
  String? latitude = '';
  String? longitude = '';
  String? pincode = '';
  LatLng? _pickedLocation;

  Future<List<Prediction>> getSuggestions(String query) async {
    final response = await places.autocomplete(
      query,
      language: "en",
      //components: [Component(Component.country, "in")],
    );
    return response.predictions;
  }

  Future<void> fetchPlaceDetails(String placeId) async {
    final detail = await places.getDetailsByPlaceId(placeId);
    final result = detail.result;

    final lat = result.geometry?.location.lat;
    final lng = result.geometry?.location.lng;
    final desc = result.formattedAddress;

    setState(() {
      selectedAddress = desc;
      latitude = lat.toString();
      longitude = lng.toString();

      _pickedLocation = LatLng(lat!, lng!); // ✅ ADDED: Set picked location
    });

    fetchAddressFromCoordinates(lat!, lng!);
  }

  Future<void> fetchAddressFromCoordinates(double lat, double lng) async {
    final response = await http.get(Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=AIzaSyDYqeQ__gEJxce30Gjg6a_6Ql3IkupjKds'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'];

      if (results.length > 0) {
        final components = results[0]['address_components'] as List;
        final postal = components.firstWhere(
              (c) => (c['types'] as List).contains('postal_code'),
          orElse: () => null,
        );

        setState(() {
          pincode = postal != null ? postal['long_name'] : '';
        });
      }
    }
  }

  void _selectLocation(LatLng position) {
    setState(() {
      _pickedLocation = position;
    });
  }

  void _confirmLocation() {
    if (_pickedLocation != null && selectedAddress != null) { // ✅ MODIFIED
      final result = {
        "address": selectedAddress,
        "latitude": _pickedLocation!.latitude,
        "longitude": _pickedLocation!.longitude,
        "pincode": pincode, // ✅ ADDED
      };
      print(pincode);
      Navigator.pop(context, result); // Return data to previous screen
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select a location first")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: DefaultColor.mainColor,
          foregroundColor: Colors.white,
          title: Text("Search Location")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TypeAheadField<Prediction>(
              controller: _controller,
              builder: (context, controller, focusNode) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(labelText: "Search Address"),
                );
              },
              suggestionsCallback: (pattern) async {
                return await getSuggestions(pattern);
              },
              itemBuilder: (context, suggestion) {
                return ListTile(title: Text(suggestion.description ?? ""));
              },
              onSelected: (suggestion) {
                _controller.text = suggestion.description!;
                fetchPlaceDetails(suggestion.placeId!);
              },
            ),
            SizedBox(height: 20),
            // Text("Selected Address: $selectedAddress"),
            // Text("Latitude: $latitude"),
            // Text("Longitude: $longitude"),
            // Text("Pincode: $pincode"),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: _confirmLocation,
              child: Text("Confirm Location"),
            ),
          ],
        ),
      ),
    );
  }
}
