import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:cricket_login_app/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool isInitializing = true;
  bool isSendingOtp = false;
  bool isVerifying = false;
  bool isLoggedIn = false;

  String? _verificationId; // not used but kept for flow parity
  String? _generatedOtp;
  int resendSecondsLeft = 0;
  Timer? _resendTimer;

  AppUserProfile? profile;

  AuthProvider() {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool('logged_in') ?? false;
    final json = prefs.getString('profile_json');
    if (json != null) {
      profile = AppUserProfile.fromJson(json);
    }
    isInitializing = false;
    notifyListeners();
  }

  Future<void> startPhoneVerification(String fullPhone) async {
    isSendingOtp = true;
    notifyListeners();
    _generatedOtp = _generateOtp(4);
    _verificationId = 'local';
    _startResendCountdown();
    await Future.delayed(const Duration(milliseconds: 600));
    isSendingOtp = false;
    notifyListeners();
    debugPrint('DEBUG OTP (for testing): $_generatedOtp');
  }

  String _generateOtp(int len) {
    final rand = Random();
    return List.generate(len, (_) => rand.nextInt(10)).join();
  }

  void _startResendCountdown() {
    resendSecondsLeft = 30;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      resendSecondsLeft--;
      if (resendSecondsLeft <= 0) t.cancel();
      notifyListeners();
    });
  }

  Future<bool> submitOtp(String code) async {
    isVerifying = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 300));
    final ok = code == _generatedOtp;
    if (ok) {
      isLoggedIn = true;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('logged_in', true);
      await prefs.setString('uid', 'local-user');
    }
    isVerifying = false;
    notifyListeners();
    return ok;
  }

  Future<void> saveProfile(AppUserProfile p) async {
    profile = p;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_json', p.toJson());
    notifyListeners();
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    isLoggedIn = false;
    profile = null;
    notifyListeners();
  }
}
