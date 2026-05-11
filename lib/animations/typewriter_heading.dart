import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class TypewriterHeading extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final VoidCallback? onComplete;
  final Duration speed;

  const TypewriterHeading({
    super.key,
    required this.text,
    this.style,
    this.onComplete,
    this.speed = const Duration(milliseconds: 110),
  });

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = style ??
        Theme.of(context).textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
            );

    return AnimatedTextKit(
      isRepeatingAnimation: false,
      totalRepeatCount: 1,
      onFinished: onComplete,
      animatedTexts: [
        TypewriterAnimatedText(
          text,
          textStyle: effectiveStyle,
          speed: speed,
          cursor: '|',
        ),
      ],
    );
  }
}
