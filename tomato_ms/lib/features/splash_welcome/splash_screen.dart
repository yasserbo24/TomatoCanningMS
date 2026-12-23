import 'package:material_ui/material_ui.dart';

import 'dart:async';

import 'package:tomato_ms/core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  final Widget nextScreen;

  const SplashScreen({super.key, required this.nextScreen});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _titleSlide;
  late Animation<double> _taglineOpacity;
  late Animation<double> _ringOpacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    );

    _logoScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.15, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 0.45),
    );

    _ringOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.55),
    );

    _titleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.50, 0.75),
    );

    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.50, 0.78, curve: Curves.easeOut),
          ),
        );

    _taglineOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.75, 1.0),
    );

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await _controller.forward();

    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;

    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => widget.nextScreen));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.deepForest,
              AppColors.darkGreen,
              AppColors.forestGreen,
            ],
          ),
        ),

        child: Stack(
          children: [
            // Background decorative leaf
            Positioned(
              left: -75,
              bottom: -35,
              child: CustomPaint(
                size: const Size(280, 230),
                painter: LeafPainter(),
              ),
            ),

            // Main content
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Animated logo
                      SizedBox(
                        width: 180,
                        height: 180,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer circle
                            Opacity(
                              opacity: _ringOpacity.value * 0.5,
                              child: Container(
                                width: 155,
                                height: 155,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.sageGreen,
                                    width: 0.8,
                                  ),
                                ),
                              ),
                            ),

                            // Inner circle
                            Opacity(
                              opacity: _ringOpacity.value,
                              child: Container(
                                width: 125,
                                height: 125,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.sageGreen,
                                    width: 0.8,
                                  ),
                                ),
                              ),
                            ),

                            // Tomato logo
                            Opacity(
                              opacity: _logoOpacity.value,
                              child: Transform.scale(
                                scale: _logoScale.value,
                                child: const Icon(Icons.energy_savings_leaf),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // App name
                      FadeTransition(
                        opacity: _titleOpacity,
                        child: SlideTransition(
                          position: _titleSlide,
                          child: const Text(
                            'TomatoFlow',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -1,
                              color: AppColors.mintWhite,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Tagline
                      FadeTransition(
                        opacity: _taglineOpacity,
                        child: const Text(
                          'From Harvest to Production',
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: 0.5,
                            color: AppColors.mintWhite,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Bottom branding
            Positioned(
              bottom: 75,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _taglineOpacity,
                child: const Text(
                  'CULTIVATED FOR INDUSTRY',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                    color: AppColors.sageGreen,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Decorative botanical outline
class LeafPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.sageGreen.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(
        size.width * 0.15,
        size.height * 0.35,
        size.width * 0.85,
        size.height * 0.05,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.75,
        0,
        size.height,
      );

    canvas.drawPath(path, paint);

    final vein = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(
        size.width * 0.4,
        size.height * 0.5,
        size.width * 0.85,
        size.height * 0.05,
      );

    canvas.drawPath(vein, paint);
  }

  @override
  bool shouldRepaint(covariant LeafPainter oldDelegate) {
    return false;
  }
}
