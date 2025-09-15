import 'package:cricket_login_app/models/user_model.dart';
import 'package:cricket_login_app/screens/profile_step3_handedness.dart';
import 'package:cricket_login_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class ProfileStep2PlayerType extends StatefulWidget {
  static const routeName = '/profile/player-type';
  const ProfileStep2PlayerType({super.key});

  @override
  State<ProfileStep2PlayerType> createState() => _ProfileStep2PlayerTypeState();
}

class _ProfileStep2PlayerTypeState extends State<ProfileStep2PlayerType> {
  String? _playerType; // batsman bowler allrounder
  final TextEditingController _typeNameCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map? ?? {};
    final AppUserProfile base = args['profile'] as AppUserProfile;
    final String? avatarPath = args['avatarPath'] as String?;

    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      bottomNavigationBar: _bottomBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text('Type of player', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _option('Batsman', 'batsman'),
            _option('Bowler', 'bowler'),
            _option('All Rounder', 'allrounder'),
            const SizedBox(height: 16),
            TextField(
              controller: _typeNameCtrl,
              decoration: const InputDecoration(
                hintText: 'Type of player name (e.g., Opener, Leg Spinner)',
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Next',
              onPressed: _playerType == null
                  ? null
                  : () {
                      Navigator.pushNamed(context, ProfileStep3Handedness.routeName, arguments: {
                        'profile': base.copyWith(playerType: _playerType, name: base.name),
                        'avatarPath': avatarPath,
                        'typeName': _typeNameCtrl.text.trim(),
                      });
                    },
            )
          ],
        ),
      ),
    );
  }

  Widget _option(String label, String value) {
    final selected = _playerType == value;
    return InkWell(
      onTap: () => setState(() => _playerType = value),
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
            Icon(Icons.sports_cricket_outlined, color: selected ? const Color(0xFFFF6A00) : Colors.black54),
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
