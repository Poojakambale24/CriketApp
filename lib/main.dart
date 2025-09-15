import 'package:cricket_login_app/providers/auth_provider.dart';
import 'package:cricket_login_app/screens/home_screen.dart';
import 'package:cricket_login_app/screens/login_screen.dart';
import 'package:cricket_login_app/screens/otp_verify_screen.dart';
import 'package:cricket_login_app/screens/profile_step1_personal.dart';
import 'package:cricket_login_app/screens/profile_step2_player_type.dart';
import 'package:cricket_login_app/screens/profile_step3_handedness.dart';
import 'package:cricket_login_app/screens/sending_otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CricketLoginApp());
}

class CricketLoginApp extends StatelessWidget {
  const CricketLoginApp({super.key});

  static const Color primaryOrange = Color(0xFFFF6A00);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CricketLoginApp',
        theme: ThemeData(
          fontFamily: 'Roboto',
          primaryColor: primaryOrange,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryOrange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              minimumSize: const Size(double.infinity, 48),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const RootGate(),
          LoginScreen.routeName: (_) => const LoginScreen(),
          SendingOtpScreen.routeName: (_) => const SendingOtpScreen(),
          OtpVerifyScreen.routeName: (_) => const OtpVerifyScreen(),
          ProfileStep1Personal.routeName: (_) => const ProfileStep1Personal(),
          ProfileStep2PlayerType.routeName: (_) => const ProfileStep2PlayerType(),
          ProfileStep3Handedness.routeName: (_) => const ProfileStep3Handedness(),
          HomeScreen.routeName: (_) => const HomeScreen(),
        },
      ),
    );
  }
}

class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        if (auth.isInitializing) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (auth.isLoggedIn) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
