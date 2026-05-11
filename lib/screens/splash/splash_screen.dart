import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _exitController;
  late final Animation<double> _fade;
  late final Animation<double> _scale;
  bool _typingDone = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeInOutCubic),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: 1.08,
    ).animate(CurvedAnimation(parent: _exitController, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _exitController.dispose();
    super.dispose();
  }

  Future<void> _onTypingComplete() async {
    if (_navigated) return;
    setState(() => _typingDone = true);
    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;
    await _exitController.forward();
    if (!mounted) return;
    _navigated = true;
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _exitController,
        builder: (context, _) {
          return Opacity(
            opacity: _fade.value,
            child: Transform.scale(
              scale: _scale.value,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFF7F8FC),
                      Color(0xFFEDE9FE),
                      Color(0xFFFCE7F3),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Soft ambient blobs
                    Positioned(
                      top: -60,
                      left: -40,
                      child: _Blob(
                        size: 220,
                        color: AppColors.primary.withValues(alpha: 0.18),
                      ),
                    ),
                    Positioned(
                      bottom: -80,
                      right: -60,
                      child: _Blob(
                        size: 280,
                        color: AppColors.accent.withValues(alpha: 0.20),
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: AnimatedTextKit(
                          isRepeatingAnimation: false,
                          totalRepeatCount: 1,
                          onFinished: _onTypingComplete,
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Review',
                              speed: const Duration(milliseconds: 220),
                              cursor: '',
                              textStyle: GoogleFonts.dancingScript(
                                fontSize: 110,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                                letterSpacing: -1,
                                shadows: [
                                  Shadow(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.18,
                                    ),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 64,
                      left: 0,
                      right: 0,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 500),
                        opacity: _typingDone ? 1.0 : 0.0,
                        child: Center(
                          child: Text(
                            'Loading your dashboard…',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;

  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 80, spreadRadius: 20)],
      ),
    );
  }
}
