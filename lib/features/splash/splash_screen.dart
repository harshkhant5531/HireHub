import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

import '../dashboard/views/dashboard_screen.dart';
import '../profile/controllers/auth_controller.dart';
import '../profile/views/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Controllers
  late AnimationController _gridController;
  late AnimationController _scanController;
  late AnimationController _orbController;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _badgeController;
  late AnimationController _exitController;

  // Grid
  late Animation<double> _gridOpacity;

  // Scan line
  late Animation<double> _scanLine;

  // Logo
  late Animation<double> _logoOpacity;
  late Animation<double> _logoScale;
  late Animation<Offset> _logoSlide;

  // Tagline
  late Animation<double> _taglineOpacity;
  late Animation<Offset> _taglineSlide;

  // Badge + dots
  late Animation<double> _badgeOpacity;

  // Exit
  late Animation<double> _exitOpacity;
  late Animation<double> _exitScale;

  @override
  void initState() {
    super.initState();
    _setupControllers();
    _setupAnimations();
    _runSequence();
  }

  void _setupControllers() {
    _gridController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _orbController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _badgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  void _setupAnimations() {
    _gridOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gridController, curve: Curves.easeOut),
    );

    _scanLine = Tween<double>(begin: -0.1, end: 1.1).animate(
      CurvedAnimation(parent: _scanController, curve: Curves.easeInOut),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
      ),
    );

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.55, end: 1.08)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 65,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.08, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 35,
      ),
    ]).animate(_logoController);

    _logoSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOut),
    );

    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );

    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );

    _badgeOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _badgeController, curve: Curves.easeOut),
    );

    _exitOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _exitController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );

    _exitScale = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeIn),
    );
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 150));
    _gridController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _scanController.forward();

    await Future.delayed(const Duration(milliseconds: 550));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    _textController.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    _badgeController.forward();

    await Future.delayed(const Duration(milliseconds: 1400));
    _exitController.forward();

    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) {
      final authCtrl = Get.find<AuthController>();
      if (authCtrl.isLoggedIn.value) {
        Get.off(
          () => const DashboardScreen(),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 500),
        );
      } else {
        Get.off(
          () => const LoginScreen(),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 500),
        );
      }
    }
  }

  @override
  void dispose() {
    _gridController.dispose();
    _scanController.dispose();
    _orbController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _badgeController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: _SplashColors.ink,
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _exitController,
          _orbController,
          _gridController,
          _scanController,
        ]),
        builder: (context, child) {
          return Opacity(
            opacity: _exitOpacity.value,
            child: Transform.scale(
              scale: _exitScale.value,
              child: Stack(
                children: [
                  // Layer 1: animated dot grid
                  FadeTransition(
                    opacity: _gridOpacity,
                    child: CustomPaint(
                      size: size,
                      painter:
                          _DotGridPainter(progress: _orbController.value),
                    ),
                  ),

                  // Layer 2: scan line sweep
                  AnimatedBuilder(
                    animation: _scanLine,
                    builder: (context, child) => CustomPaint(
                      size: size,
                      painter: _ScanLinePainter(position: _scanLine.value),
                    ),
                  ),

                  // Layer 3: corner decorations
                  ..._buildCornerDecorations(),

                  // Layer 4: floating shapes
                  ..._buildFloatingShapes(size),

                  // Layer 5: center content
                  Center(child: child!),

                  // Layer 6: live indicator
                  Positioned(
                    bottom: 52,
                    left: 0,
                    right: 0,
                    child: FadeTransition(
                      opacity: _badgeOpacity,
                      child: const Center(child: _LiveIndicator()),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        child: _buildCenterContent(),
      ),
    );
  }

  Widget _buildCenterContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SlideTransition(
          position: _logoSlide,
          child: FadeTransition(
            opacity: _logoOpacity,
            child: ScaleTransition(
              scale: _logoScale,
              child: const _LogoBlock(),
            ),
          ),
        ),
        const SizedBox(height: 30),
        SlideTransition(
          position: _taglineSlide,
          child: FadeTransition(
            opacity: _taglineOpacity,
            child: const _Tagline(),
          ),
        ),
        const SizedBox(height: 44),
        FadeTransition(
          opacity: _badgeOpacity,
          child: const _PulsingDots(),
        ),
      ],
    );
  }

  List<Widget> _buildCornerDecorations() {
    return [
      Positioned(
        top: 44,
        left: 28,
        child: FadeTransition(
          opacity: _gridOpacity,
          child: Opacity(
            opacity: 0.5,
            child: CustomPaint(
              size: const Size(36, 36),
              painter: _BracketPainter(color: _SplashColors.accent),
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 44,
        right: 28,
        child: FadeTransition(
          opacity: _gridOpacity,
          child: Opacity(
            opacity: 0.5,
            child: Transform.rotate(
              angle: math.pi,
              child: CustomPaint(
                size: const Size(36, 36),
                painter: _BracketPainter(color: _SplashColors.accent),
              ),
            ),
          ),
        ),
      ),
      Positioned(
        top: 40,
        right: 32,
        child: FadeTransition(
          opacity: _gridOpacity,
          child: Opacity(
            opacity: 0.3,
            child: CustomPaint(
              size: const Size(20, 20),
              painter: _CrosshairPainter(color: _SplashColors.accent),
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 40,
        left: 32,
        child: FadeTransition(
          opacity: _gridOpacity,
          child: Opacity(
            opacity: 0.3,
            child: CustomPaint(
              size: const Size(20, 20),
              painter: _CrosshairPainter(color: _SplashColors.accent),
            ),
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildFloatingShapes(Size size) {
    return [
      // Top-right spinning ring
      Positioned(
        top: size.height * 0.13,
        right: 36,
        child: AnimatedBuilder(
          animation: _orbController,
          builder: (context, child) => Transform.rotate(
            angle: _orbController.value * 2 * math.pi,
            child: Opacity(
              opacity: 0.22,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:
                      Border.all(color: _SplashColors.accent, width: 1.5),
                ),
                child: Center(
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: _SplashColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

      // Bottom-left floating square
      Positioned(
        bottom: size.height * 0.18,
        left: 24,
        child: AnimatedBuilder(
          animation: _orbController,
          builder: (context, child) {
            final t = _orbController.value;
            return Transform.translate(
              offset: Offset(0, math.sin(t * 2 * math.pi) * 9),
              child: Transform.rotate(
                angle: t * math.pi * 0.6,
                child: Opacity(
                  opacity: 0.18,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: _SplashColors.accent, width: 1.5),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),

      // Mid-left floating triangle
      Positioned(
        top: size.height * 0.36,
        left: 18,
        child: AnimatedBuilder(
          animation: _orbController,
          builder: (context, child) {
            final t = _orbController.value;
            return Transform.translate(
              offset: Offset(
                math.cos(t * 2 * math.pi) * 6,
                math.sin(t * 2 * math.pi) * 6,
              ),
              child: Opacity(
                opacity: 0.14,
                child: CustomPaint(
                  size: const Size(22, 20),
                  painter: _TrianglePainter(color: _SplashColors.accent),
                ),
              ),
            );
          },
        ),
      ),

      // Mid-right floating diamond
      Positioned(
        top: size.height * 0.62,
        right: 22,
        child: AnimatedBuilder(
          animation: _orbController,
          builder: (context, child) {
            final t = _orbController.value;
            return Transform.rotate(
              angle: t * math.pi * 0.8 + math.pi / 4,
              child: Opacity(
                opacity: 0.13,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: _SplashColors.accent, width: 1.5),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ];
  }
}

// ─── Splash-only color palette ────────────────────────────────────────────────
// (separate from AppColors so it doesn't pollute the main theme)
class _SplashColors {
  static const Color ink = Color(0xFF0A0A0F);
  static const Color paper = Color(0xFFF5F3EE);
  static const Color accent = Color(0xFFD4F53C);
  static const Color muted = Color(0xFF8A8A99);
  static const Color success = Color(0xFF2ED573);
}

// ─── Logo Block ───────────────────────────────────────────────────────────────
class _LogoBlock extends StatelessWidget {
  const _LogoBlock();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Icon tile
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: _SplashColors.accent,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: _SplashColors.accent.withValues(alpha: 0.3),
                blurRadius: 32,
                spreadRadius: 4,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: _SplashColors.ink.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              const Center(
                child: Text(
                  'HH',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w400,
                    color: _SplashColors.ink,
                    letterSpacing: -1,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        // Wordmark
        const Text(
          'HireHub',
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.w300,
            color: _SplashColors.paper,
            letterSpacing: -2.0,
            height: 1,
          ),
        ),

        const SizedBox(height: 6),

        // Decorative underline rule
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 24, height: 1.5, color: _SplashColors.accent),
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                border: Border.all(
                  color: _SplashColors.accent.withValues(alpha: 0.4),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'JOB DISCOVERY',
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                  color: _SplashColors.accent.withValues(alpha: 0.7),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(width: 24, height: 1.5, color: _SplashColors.accent),
          ],
        ),
      ],
    );
  }
}

// ─── Tagline ──────────────────────────────────────────────────────────────────
class _Tagline extends StatelessWidget {
  const _Tagline();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          'YOUR CAREER,',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 4.5,
            color: _SplashColors.muted,
          ),
        ),
        SizedBox(height: 2),
        Text(
          'AMPLIFIED.',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 4.5,
            color: _SplashColors.accent,
          ),
        ),
      ],
    );
  }
}

// ─── Pulsing Loading Dots ─────────────────────────────────────────────────────
class _PulsingDots extends StatefulWidget {
  const _PulsingDots();

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final delay = i * 0.28;
            final raw = _ctrl.value - delay;
            final t = (raw - raw.floor()).clamp(0.0, 1.0);
            final scale =
                (math.sin(t * math.pi) * 0.7 + 0.3).clamp(0.3, 1.0);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _SplashColors.accent.withValues(alpha: scale),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}

// ─── Live Indicator ───────────────────────────────────────────────────────────
class _LiveIndicator extends StatefulWidget {
  const _LiveIndicator();

  @override
  State<_LiveIndicator> createState() => _LiveIndicatorState();
}

class _LiveIndicatorState extends State<_LiveIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: _SplashColors.success
                        .withValues(alpha: 0.15 + _pulse.value * 0.1),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _SplashColors.success
                        .withValues(alpha: 0.7 + _pulse.value * 0.3),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Text(
              'LIVE JOB FEED  ·  ARBEITNOW',
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.2,
                color: _SplashColors.muted,
              ),
            ),
          ],
        );
      },
    );
  }
}

// ─── Custom Painters ──────────────────────────────────────────────────────────

class _DotGridPainter extends CustomPainter {
  final double progress;
  const _DotGridPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 34.0;
    final cols = (size.width / spacing).ceil() + 2;
    final rows = (size.height / spacing).ceil() + 2;
    final cx = size.width / 2;
    final cy = size.height / 2;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final x = c * spacing - (spacing / 2);
        final y = r * spacing - (spacing / 2);
        final dist = math.sqrt(
          math.pow(x - cx, 2) + math.pow(y - cy, 2),
        );
        final wave = math.sin(dist * 0.014 - progress * math.pi * 2);
        final opacity = (wave * 0.5 + 0.5) * 0.16;

        canvas.drawCircle(
          Offset(x, y),
          1.4,
          Paint()
            ..color = _SplashColors.accent.withValues(alpha: opacity)
            ..style = PaintingStyle.fill,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter old) => old.progress != progress;
}

class _ScanLinePainter extends CustomPainter {
  final double position;
  const _ScanLinePainter({required this.position});

  @override
  void paint(Canvas canvas, Size size) {
    if (position <= -0.05 || position >= 1.05) return;
    final y = position * size.height;

    canvas.drawRect(
      Rect.fromLTWH(0, y - 50, size.width, 100),
      Paint()
        ..color = _SplashColors.accent.withValues(alpha: 0.06)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 28),
    );
    canvas.drawLine(
      Offset(0, y),
      Offset(size.width, y),
      Paint()
        ..color = _SplashColors.accent.withValues(alpha: 0.35)
        ..strokeWidth = 1.2,
    );
    canvas.drawLine(
      Offset(0, y + 4),
      Offset(size.width, y + 4),
      Paint()
        ..color = _SplashColors.accent.withValues(alpha: 0.10)
        ..strokeWidth = 0.6,
    );
  }

  @override
  bool shouldRepaint(_ScanLinePainter old) => old.position != position;
}

class _BracketPainter extends CustomPainter {
  final Color color;
  const _BracketPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;
    final armLen = size.width * 0.55;
    canvas.drawLine(const Offset(0, 0), Offset(0, armLen), paint);
    canvas.drawLine(const Offset(0, 0), Offset(armLen, 0), paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _CrosshairPainter extends CustomPainter {
  final Color color;
  const _CrosshairPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    final cx = size.width / 2;
    final cy = size.height / 2;
    canvas.drawLine(Offset(cx, 0), Offset(cx, size.height), paint);
    canvas.drawLine(Offset(0, cy), Offset(size.width, cy), paint);
    canvas.drawCircle(Offset(cx, cy), 2.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_) => false;
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  const _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
