import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'name@example.com');
  final _passwordController = TextEditingController(text: '••••••••');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'MARCO POLO',
          style: AppTypography.headlineMedium(color: Colors.black87).copyWith(
            fontSize: 18,
            letterSpacing: 4.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Row(
        children: [
          // Visual Hero Side (Desktop / Wide screen simulator)
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(40),
              color: AppColors.surfaceContainerLow,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header
                      Text(
                        'MEMBER PORTAL',
                        style: AppTypography.labelCaps(color: AppColors.primary).copyWith(
                          letterSpacing: 2.0,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Welcome back to\nMarco Polo',
                        style: AppTypography.headlineMedium(color: AppColors.onSurface).copyWith(
                          fontSize: 28,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 48),
                      // Email
                      Text(
                        'EMAIL ADDRESS',
                        style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant),
                      ),
                      TextField(
                        controller: _emailController,
                        style: AppTypography.bodyMedium(color: Colors.black),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.outlineVariant),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'PASSWORD',
                            style: AppTypography.labelTiny(color: AppColors.onSurfaceVariant),
                          ),
                          Text(
                            'FORGOT?',
                            style: AppTypography.labelTiny(color: AppColors.primary),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        style: AppTypography.bodyMedium(color: Colors.black),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.outlineVariant),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      // Sign In Button
                      SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => const MainShell()),
                              (route) => false,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.onSecondaryFixed,
                            foregroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'SIGN IN',
                            style: AppTypography.labelCaps(color: Colors.white).copyWith(
                              letterSpacing: 2.0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // OR Continue with
                      Row(
                        children: [
                          Expanded(child: Container(height: 1, color: AppColors.outlineVariant)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'OR CONTINUE WITH',
                              style: AppTypography.labelTiny(color: AppColors.outline),
                            ),
                          ),
                          Expanded(child: Container(height: 1, color: AppColors.outlineVariant)),
                        ],
                      ),
                      const SizedBox(height: 32),
                      // Social Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                side: const BorderSide(color: AppColors.outlineVariant),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.network(
                                    'https://lh3.googleusercontent.com/aida-public/AB6AXuACuojbu_K8pYrNZ_WIccZAthplXJlcGeMiUY0v4wBKHILbsq-s5QAEF9WQeuPZwhCSn_o6bzXIafPXmwLL_vM_4tM5xWIMx0WIg1Zwm1aV0OhXbY_OWAEAdLQl_PdQ__oMxTD7WFnBwU8yJ3xKqMzSoojJST_eNTjG46PM7Y8TX3EhjplgE68URIE1sXm4ns9d7Ai3x8Yk8Rjim0404Cmr5BuGbc1XMuLOhm0PZHBJTMdz7Pv15E0brJcJEicHMTuvDN3MrF-i4vs',
                                    height: 18,
                                    width: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'GOOGLE',
                                    style: AppTypography.labelTiny(color: Colors.black87),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                side: const BorderSide(color: AppColors.outlineVariant),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.facebook,
                                    color: Colors.blue[800],
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'META',
                                    style: AppTypography.labelTiny(color: Colors.black87),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                      // Request invitation
                      Text(
                        'New to the collection?',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyMedium(color: AppColors.onSurfaceVariant).copyWith(
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: AppColors.primary),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                        child: Text(
                          'REQUEST AN INVITATION',
                          style: AppTypography.labelCaps(color: AppColors.primary).copyWith(
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
