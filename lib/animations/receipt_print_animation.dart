import 'package:flutter/material.dart';

class ReceiptPrintAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final bool autoStart;

  const ReceiptPrintAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 2200),
    this.autoStart = true,
  });

  @override
  State<ReceiptPrintAnimation> createState() => ReceiptPrintAnimationState();
}

class ReceiptPrintAnimationState extends State<ReceiptPrintAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _slide = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    if (widget.autoStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.forward();
      });
    }
  }

  void start() => _controller.forward(from: 0);
  void reset() => _controller.reset();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
