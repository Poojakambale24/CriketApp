import 'dart:io';

import 'package:cricket_login_app/models/user_model.dart';
import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/home_screen.dart';
import 'package:cricket_login_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileStep3Handedness extends StatefulWidget {
  static const routeName = '/profile/handedness';
  const ProfileStep3Handedness({super.key});

  @override
  State<ProfileStep3Handedness> createState() => _ProfileStep3HandednessState();
}

class _ProfileStep3HandednessState extends State<ProfileStep3Handedness> {
  String? _hand;
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map? ?? {};
    AppUserProfile base = args['profile'] as AppUserProfile;
    final String? typeName = args['typeName'] as String?;
    final String? avatarDataUri = args['avatarDataUri'] as String?;

    final isBowler = base.playerType == 'bowler';
    final title = isBowler ? 'Type of bowler' : 'Type of batsman';

    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      bottomNavigationBar: _bottomBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (typeName != null && typeName.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text('Selected: ${base.playerType} • $typeName', style: const TextStyle(color: Colors.grey)),
              ),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _option('Right-Handed', 'right'),
            _option('Left-Handed', 'left'),
            const Spacer(),
            PrimaryButton(
              label: 'Save',
              isLoading: _saving,
              onPressed: _hand == null
                  ? null
                  : () async {
                      setState(() => _saving = true);
                      try {
                        base = base.copyWith(handedness: _hand, typeName: typeName, avatarUrl: avatarDataUri);
                        await context.read<AuthProvider>().saveProfile(base);
                        if (!mounted) return;
                        Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (_) => false);
                      } catch (e) {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to save: $e')),
                        );
                      } finally {
                        if (mounted) setState(() => _saving = false);
                      }
                    },
            )
          ],
        ),
      ),
    );
  }

  Widget _option(String label, String value) {
    final selected = _hand == value;
    return InkWell(
      onTap: () => setState(() => _hand = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? const Color(0xFFFF6A00) : Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const Icon(Icons.pan_tool_outlined),
            const SizedBox(width: 12),
            Expanded(child: Text(label)),
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, color: selected ? const Color(0xFFFF6A00) : Colors.black45),
          ],
        ),
      ),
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
