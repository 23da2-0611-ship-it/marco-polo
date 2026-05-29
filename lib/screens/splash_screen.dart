import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import 'registration_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.brandBurgundy,
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const RegistrationScreen()),
            );
          },
          behavior: HitTestBehavior.opaque,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 40),
              // Center Branding
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'MARCO\nPOLO',
                      textAlign: TextAlign.center,
                      style: AppTypography.displayLarge(color: Colors.white).copyWith(
                        letterSpacing: 8.0,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 64,
                      height: 1,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'CURATED DISCOVERY',
                      style: AppTypography.labelCaps(color: Colors.grey[400]!).copyWith(
                        letterSpacing: 2.5,
                      ),
                    ),
                  ],
                ),
              ),
              // Footer
              Column(
                children: [
                  Container(
                    width: 1,
                    height: 48,
                    color: Colors.white.withOpacity(0.1),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'EST. 2024',
                    style: AppTypography.labelTiny(color: Colors.grey[600]!).copyWith(
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
