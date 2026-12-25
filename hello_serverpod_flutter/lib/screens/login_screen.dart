import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const navy = Color(0xFF142B52);
  static const blue = Color(0xFF3157D5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFEAF5FF),
              Color(0xFFF9FCFF),
              Color(0xFFDCEEFF),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -85,
              right: -70,
              child: _backgroundCircle(220),
            ),
            Positioned(
              bottom: -100,
              left: -85,
              child: _backgroundCircle(250),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 470),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.88),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white,
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: navy.withOpacity(0.08),
                                blurRadius: 30,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF53A9F2),
                                      Color(0xFF2465CE),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(19),
                                ),
                                child: const Icon(
                                  Icons.home_rounded,
                                  color: Colors.white,
                                  size: 38,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'QuoteBridge',
                                style: TextStyle(
                                  color: navy,
                                  fontSize: 25,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Your trusted home service partner',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF71849E),
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'Sign in or create an account',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: navy,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'We will send a one-time verification code to your email.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF71849E),
                                  fontSize: 12,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 22),
                              Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: ColorScheme.fromSeed(
                                    seedColor: blue,
                                  ),
                                ),
                                child: EmailOtpSignInWidget(
                                  client: client,
                                  allowPasswordSignIn: false,
                                  onError: (error) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Sign-in error: $error'),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _backgroundCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF70B3F0).withOpacity(0.28),
        shape: BoxShape.circle,
      ),
    );
  }
}
