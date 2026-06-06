import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../dashboard/views/dashboard_screen.dart';

// --- Local Color Palette derived from screenshot ---
class _LoginTheme {
  static const Color bg = Color(0xFFFAF9F4);
  static const Color brandLime = Color(0xFFDFF84A);
  static const Color ink = Color(0xFF1E1E1E);
  static const Color textLight = Color(0xFF8B8B97);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController authCtrl = Get.find<AuthController>();
  final TextEditingController emailCtrl = TextEditingController(text: 'demo@gmail.com');
  final TextEditingController pwCtrl = TextEditingController(text: '123');

  bool _obscurePassword = true;
  bool _isFormFilled = false;

  @override
  void initState() {
    super.initState();
    emailCtrl.addListener(_validateInputs);
    pwCtrl.addListener(_validateInputs);
    _validateInputs(); // Trigger initial validation
  }

  @override
  void dispose() {
    emailCtrl.removeListener(_validateInputs);
    pwCtrl.removeListener(_validateInputs);
    emailCtrl.dispose();
    pwCtrl.dispose();
    super.dispose();
  }

  void _validateInputs() {
    final filled = emailCtrl.text.isNotEmpty && pwCtrl.text.isNotEmpty;
    if (filled != _isFormFilled) {
      setState(() {
        _isFormFilled = filled;
      });
    }
  }

  void _handleLogin() {
    final email = emailCtrl.text.trim();
    final pw = pwCtrl.text.trim();

    if (email == 'demo@gmail.com' && pw == '123') {
      authCtrl.login(email, pw);
      Get.offAll(() => const DashboardScreen());
    } else {
      Get.snackbar(
        'Invalid Credentials',
        'Please use demo@gmail.com and password 123',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 4),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _LoginTheme.bg,
      body: Stack(
        children: [
          // Dot Grid Background
          Positioned.fill(
            child: CustomPaint(
              painter: _StaticDotGridPainter(),
            ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  
                  // Top Row: HH Logo and LIVE badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLogo(),
                      _buildLiveBadge(),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Header text
                  const Text(
                    'Welcome\nback.',
                    style: TextStyle(
                      fontFamily: 'serif',
                      height: 1.1,
                      fontSize: 42,
                      fontWeight: FontWeight.w500,
                      color: _LoginTheme.ink,
                      letterSpacing: -1.0,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Subtitle
                  const Text(
                    'Sign in to discover your next\nrole.',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 13,
                      height: 1.5,
                      color: _LoginTheme.textLight,
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Form Fields
                  _buildLabel('EMAIL ADDRESS'),
                  const SizedBox(height: 8),
                  _buildInputField(
                    controller: emailCtrl,
                    hint: 'you@company.com',
                    isEmail: true,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  _buildLabel('PASSWORD'),
                  const SizedBox(height: 8),
                  _buildInputField(
                    controller: pwCtrl,
                    hint: '••••••••',
                    isPassword: true,
                  ),
                  
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(
                          fontSize: 13,
                          color: _LoginTheme.textLight,
                          decoration: TextDecoration.underline,
                          decorationColor: _LoginTheme.textLight,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Sign In Button
                  _buildSignInButton(),
                  
                  const SizedBox(height: 32),
                  
                  // OR divider
                  Row(
                    children: [
                      const Expanded(child: Divider(color: Color(0xFFE4E4DF))),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.0,
                            color: _LoginTheme.textLight.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                      const Expanded(child: Divider(color: Color(0xFFE4E4DF))),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Social Buttons
                  Row(
                    children: [
                      Expanded(
                        child: _buildSocialButton(
                          label: 'Google',
                          icon: Icons.g_mobiledata_rounded,
                          iconColor: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSocialButton(
                          label: 'LinkedIn',
                          // Custom simple linkedin looking icon since native material doesn't have a perfect one
                          icon: Icons.work, 
                          iconColor: _LoginTheme.ink,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Footer
                  Center(
                    child: Wrap(
                      children: [
                        const Text(
                          'New to HireHub? ',
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                            color: _LoginTheme.textLight,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: const Text(
                            'Create account',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: _LoginTheme.ink,
                              decoration: TextDecoration.underline,
                              decorationThickness: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: _LoginTheme.brandLime,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // inner tint square
          Positioned(
            top: 7,
            left: 7,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const Center(
            child: Text(
              'HH',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: _LoginTheme.ink,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE4E4DF)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Colors.greenAccent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'LIVE',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.0,
              color: _LoginTheme.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.5,
        color: _LoginTheme.textLight,
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    bool isEmail = false,
    bool isPassword = false,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1F5), // Light gray background matching screenshot preference
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && _obscurePassword,
        style: const TextStyle(
          color: _LoginTheme.ink, // Dark text color to fix visibility
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: _LoginTheme.textLight.withValues(alpha: 0.6),
            fontSize: 15,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          suffixIcon: isEmail
              ? const Icon(Icons.mail_outline_rounded, color: _LoginTheme.textLight, size: 20)
              : isPassword
                  ? GestureDetector(
                      onTap: () => setState(() => _obscurePassword = !_obscurePassword),
                      child: Container(
                        margin: const EdgeInsets.only(right: 4, top: 4, bottom: 4),
                        decoration: const BoxDecoration(
                          border: Border(left: BorderSide(color: Color(0xFFE4E4DF))),
                        ),
                        child: Icon(
                          _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: _LoginTheme.textLight,
                          size: 20,
                        ),
                      ),
                    )
                  : null,
        ),
      ),
    );
  }

  Widget _buildSignInButton() {
    return GestureDetector(
      onTap: _handleLogin,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          color: _isFormFilled ? _LoginTheme.ink : const Color(0xFFF0EFE6),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _isFormFilled ? _LoginTheme.ink : const Color(0xFFE4E4DF),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: _LoginTheme.brandLime,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'SIGN IN →',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 3.5,
                color: _isFormFilled ? Colors.white : _LoginTheme.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton({required String label, required IconData icon, required Color iconColor}) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE4E4DF)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9E9EA7), // Visible faint gray
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Custom Background Dot Grid ────────────────────────────────────────────────
class _StaticDotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 22.0; // tighter grid matches the image
    final cols = (size.width / spacing).ceil();
    final rows = (size.height / spacing).ceil();

    final paint = Paint()
      ..color = _LoginTheme.brandLime.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    for (int r = 0; r <= rows; r++) {
      for (int c = 0; c <= cols; c++) {
        canvas.drawCircle(Offset(c * spacing, r * spacing), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
