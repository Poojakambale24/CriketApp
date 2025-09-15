import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/sending_otp_screen.dart';
import 'package:cricket_login_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _countryCtrl = TextEditingController(text: '+91');
  final TextEditingController _phoneCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(leading: const SizedBox.shrink()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const Text('Login to\nyour account.', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2)),
                const SizedBox(height: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('🇮🇳', style: TextStyle(fontSize: 18)),
                    SizedBox(width: 6),
                    Text('India', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: TextFormField(
                        controller: _countryCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(hintText: '+91'),
                        validator: (v) => (v == null || v.isEmpty) ? 'Code' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(hintText: '1234567890'),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Phone required';
                          if (v.length < 8) return 'Invalid';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Mobile signup available only in India.', style: TextStyle(color: Colors.grey)),
                const Spacer(),
                PrimaryButton(
                  label: 'Next',
                  isLoading: auth.isSendingOtp,
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) return;
                    final full = '${_countryCtrl.text}${_phoneCtrl.text}';
                    await auth.startPhoneVerification(full);
                    if (!mounted) return;
                    Navigator.pushNamed(context, SendingOtpScreen.routeName, arguments: full);
                  },
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
