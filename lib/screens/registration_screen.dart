import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import 'login_screen.dart';
import 'main_shell.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _nameController = TextEditingController(text: 'Alexandros Polo');
  final _emailController = TextEditingController(text: 'alex@marcopolofashion.com');
  final _passwordController = TextEditingController(text: '••••••••');
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceContainerLow,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Sticky Header
            Container(
              width: double.infinity,
              color: const Color(0xFFFFF9F9),
              padding: const EdgeInsets.symmetric(vertical: 24),
              alignment: Alignment.center,
              child: Text(
                'MARCO POLO',
                style: AppTypography.headlineMedium(color: AppColors.brandBurgundy).copyWith(
                  letterSpacing: 4.0,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            // Hero Image
            Stack(
              children: [
                SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuATKG3vzi4jCFksCC_gftITcr3XSQE_6HdkosbuMjH1JPz8BKtW_ZcLti8_bG47PerCdJQawJWWUVz-bmBXGLnlgbkgnIxJsAmimDdk8AV4ykT7qtWWRYJO_R-i4nLNLvcx6-qKGdBrGO7Ckjjagq_gQoN7QQf2u-a-zSfXHywOebtH3WNX3B_p5Q8HcBoQUeuk3t1NLPKz_YYnQniyEWlw8UfNDnEtYklf_TSNC5UuDJlQhxYt4-hqUmGLyZA6UAN-DYkJ3qithDg',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.6),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Overlapping Card
            Transform.translate(
              offset: const Offset(0, -80),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Text(
                        'Create an Account',
                        style: AppTypography.headlineMedium(color: Colors.black).copyWith(
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Join our curated world of timeless elegance.',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyMedium(color: Colors.grey[500]!).copyWith(
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Form Fields
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FULL NAME',
                            style: AppTypography.labelTiny(color: Colors.grey[400]!).copyWith(
                              letterSpacing: 1.5,
                            ),
                          ),
                          TextField(
                            controller: _nameController,
                            style: AppTypography.bodyMedium(color: Colors.black).copyWith(fontSize: 14),
                            decoration: const InputDecoration(
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 8),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFEEEEEE)),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.primary),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'EMAIL ADDRESS',
                            style: AppTypography.labelTiny(color: Colors.grey[400]!).copyWith(
                              letterSpacing: 1.5,
                            ),
                          ),
                          TextField(
                            controller: _emailController,
                            style: AppTypography.bodyMedium(color: Colors.black).copyWith(fontSize: 14),
                            decoration: const InputDecoration(
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 8),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFEEEEEE)),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.primary),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'PASSWORD',
                            style: AppTypography.labelTiny(color: Colors.grey[400]!).copyWith(
                              letterSpacing: 1.5,
                            ),
                          ),
                          TextField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            style: AppTypography.bodyMedium(color: Colors.black).copyWith(fontSize: 14),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(vertical: 8),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  size: 18,
                                  color: Colors.grey[400],
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                              enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFEEEEEE)),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const MainShell()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brandNavy,
                            foregroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(2)),
                            ),
                            elevation: 4,
                          ),
                          child: Text(
                            'JOIN THE COLLECTION',
                            style: AppTypography.labelCaps(color: Colors.white).copyWith(
                              fontSize: 10,
                              letterSpacing: 2.0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Links
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        },
                        child: RichText(
                          text: TextSpan(
                            text: 'Already have an account? ',
                            style: AppTypography.bodyMedium(color: Colors.grey[600]!).copyWith(fontSize: 11),
                            children: [
                              TextSpan(
                                text: 'Login',
                                style: AppTypography.bodyMedium(color: Colors.black).copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'PRIVACY POLICY',
                            style: AppTypography.labelTiny(color: Colors.grey[400]!).copyWith(fontSize: 8),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '•',
                            style: AppTypography.labelTiny(color: Colors.grey[300]!).copyWith(fontSize: 10),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'TERMS OF SERVICE',
                            style: AppTypography.labelTiny(color: Colors.grey[400]!).copyWith(fontSize: 8),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
