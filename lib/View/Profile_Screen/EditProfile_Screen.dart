import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controller/ProfileProvider/EditProfileProvider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> controllers = {
    'name': TextEditingController(),
    'email': TextEditingController(),
    'contact_number': TextEditingController(),
    //'house_building': TextEditingController(),
    //'road_area_colony': TextEditingController(),
    'pincode': TextEditingController(),
    'city': TextEditingController(),
    'state': TextEditingController(),
    //'nearby_place': TextEditingController(),
    'latitude': TextEditingController(),
    'longitude': TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<EditProfileProvider>(context, listen: false);
    provider.fetchProfile().then((_) {
      final data = provider.profileData;
      data.forEach((key, value) {
        if (controllers.containsKey(key)) {
          controllers[key]!.text = value ?? '';
        }
      });
    });
  }

  @override
  void dispose() {
    controllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EditProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ...controllers.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: entry.value,
                  decoration: InputDecoration(
                    labelText: entry.key.replaceAll('_', ' ').toUpperCase(),
                    border: OutlineInputBorder(),
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final data = controllers.map((key, value) => MapEntry(key, value.text));
                final success = await provider.updateProfile(data);
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile updated successfully')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to update profile')),
                  );
                }
              },
              child: const Text('Update Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
