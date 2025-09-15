import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/profile_step1_personal.dart';
import 'package:cricket_login_app/widgets/otp_input.dart';
import 'package:cricket_login_app/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OtpVerifyScreen extends StatefulWidget {
  static const routeName = '/otp-verify';
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  String _code = '';

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final fullPhone = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final masked = fullPhone.isNotEmpty && fullPhone.length > 4
        ? '${fullPhone.substring(0, fullPhone.length - 4)}****'
        : fullPhone;

    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text('Enter OTP Sent to', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(masked, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    OtpInput(length: 4, onCompleted: (c) => setState(() => _code = c)),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: auth.resendSecondsLeft == 0
                          ? () {
                              context.read<AuthProvider>().startPhoneVerification(fullPhone);
                            }
                          : null,
                      child: Text(auth.resendSecondsLeft == 0
                          ? 'Resend'
                          : 'Resend in ${auth.resendSecondsLeft}s'),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Verify',
                isLoading: auth.isVerifying,
                onPressed: _code.length == 4
                    ? () async {
                        final ok = await auth.submitOtp(_code);
                        if (!mounted) return;
                        if (ok) {
                          Navigator.pushReplacementNamed(context, ProfileStep1Personal.routeName);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Invalid or expired OTP')),
                          );
                        }
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
