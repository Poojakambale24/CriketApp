import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/otp_verify_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SendingOtpScreen extends StatelessWidget {
  static const routeName = '/sending-otp';
  const SendingOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fullPhone = ModalRoute.of(context)?.settings.arguments as String?;
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: Consumer<AuthProvider>(builder: (context, auth, _) {
        if (!auth.isSendingOtp) {
          Future.microtask(() {
            Navigator.pushReplacementNamed(context, OtpVerifyScreen.routeName, arguments: fullPhone);
          });
        }
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.mark_email_read_outlined, size: 64, color: Colors.grey),
              SizedBox(height: 12),
              Text('Sending you OTP...'),
            ],
          ),
        );
      }),
    );
  }
}
