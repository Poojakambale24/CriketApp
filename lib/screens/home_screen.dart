import 'dart:convert';

import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  BottomNavigationBar _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _index,
      onTap: (i) => setState(() => _index = i),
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

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final p = auth.profile;

    ImageProvider? avatar;
    if (p?.avatarUrl != null && p!.avatarUrl!.startsWith('data:image')) {
      final bytes = base64Decode(p.avatarUrl!.split(',').last);
      avatar = MemoryImage(bytes);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().signOut();
              if (!mounted) return;
              Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
            },
          )
        ],
      ),
      body: Center(
        child: p == null
            ? const Text('Tab #0')
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 36, backgroundImage: avatar, child: avatar == null ? const Icon(Icons.person) : null),
                  const SizedBox(height: 12),
                  Text(p.name ?? 'No name', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('${p.playerType ?? '-'} ${p.typeName != null && p.typeName!.isNotEmpty ? '• ${p.typeName}' : ''} • ${p.handedness ?? '-'}'),
                  const SizedBox(height: 4),
                  Text('${p.city ?? '-'}, ${p.area ?? '-'}'),
                ],
              ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }
}
