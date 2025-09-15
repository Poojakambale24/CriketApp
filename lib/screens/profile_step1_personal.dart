import 'dart:convert';

import 'package:cricket_login_app/models/user_model.dart';
import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/profile_step2_player_type.dart';
import 'package:cricket_login_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProfileStep1Personal extends StatefulWidget {
  static const routeName = '/profile/personal';
  const ProfileStep1Personal({super.key});

  @override
  State<ProfileStep1Personal> createState() => _ProfileStep1PersonalState();
}

class _ProfileStep1PersonalState extends State<ProfileStep1Personal> {
  XFile? _avatarX;
  String? _dataUri; // base64 for web preview
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _city = TextEditingController();
  final _area = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final x = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (x != null) {
      _avatarX = x;
      final bytes = await x.readAsBytes();
      _dataUri = 'data:image/jpeg;base64,${base64Encode(bytes)}';
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    ImageProvider? avatarProvider;
    if (_dataUri != null) {
      avatarProvider = MemoryImage(base64Decode(_dataUri!.split(',').last));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      bottomNavigationBar: _bottomBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: avatarProvider,
                    child: avatarProvider == null ? const Icon(Icons.camera_alt_outlined, size: 28) : null,
                  ),
                ),
                const SizedBox(height: 20),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Personal details', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                _row(icon: Icons.person_outline, child: _tf(_name, 'NAME')),
                const SizedBox(height: 12),
                _row(icon: Icons.email_outlined, child: _tf(_email, 'EMAIL', type: TextInputType.emailAddress)),
                const SizedBox(height: 12),
                _row(icon: Icons.location_city_outlined, child: _tf(_city, 'CITY')),
                const SizedBox(height: 12),
                _row(icon: Icons.place_outlined, child: _tf(_area, 'AREA')),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'Next',
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    final uid = auth.profile?.uid ?? 'local-user';
                    final profile = AppUserProfile(
                      uid: uid,
                      name: _name.text.trim(),
                      email: _email.text.trim(),
                      city: _city.text.trim(),
                      area: _area.text.trim(),
                      avatarUrl: _dataUri,
                    );
                    Navigator.pushNamed(context, ProfileStep2PlayerType.routeName, arguments: {
                      'profile': profile,
                      'avatarPath': _avatarX?.path,
                      'avatarDataUri': _dataUri,
                    });
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row({required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54),
          const SizedBox(width: 12),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _tf(TextEditingController c, String hint, {TextInputType type = TextInputType.text}) {
    return TextFormField(
      controller: c,
      keyboardType: type,
      decoration: InputDecoration(
        hintText: hint,
        border: InputBorder.none,
      ),
      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
    );
  }

  Widget _bottomBar() {
    return BottomNavigationBar(
      currentIndex: 4,
      onTap: (_) {},
      selectedItemColor: const Color(0xFFFF6A00),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.sports_cricket_outlined), label: 'Matches'),
        BottomNavigationBarItem(icon: Icon(Icons.emoji_events_outlined), label: 'Tournaments'),
        BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: 'Notifications'),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
      ],
    );
  }
}
