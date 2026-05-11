import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/sentiment_model.dart';

class SentimentSelector extends StatefulWidget {
  final Sentiment? selected;
  final ValueChanged<Sentiment> onSelected;

  const SentimentSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  State<SentimentSelector> createState() => _SentimentSelectorState();
}

class _SentimentSelectorState extends State<SentimentSelector>
    with SingleTickerProviderStateMixin {
  // 0.0 = negative, 0.5 = neutral, 1.0 = positive
  double _position = 0.5;
  bool _hasInteracted = false;
  bool _isDragging = false;

  late final AnimationController _settleController;
  Animation<double>? _settleAnim;

  static const _trackHorizontalInset = 12.0;
  static const _handleSize = 36.0;

  @override
  void initState() {
    super.initState();
    _settleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _settleController.addListener(() {
      if (_settleAnim != null) {
        setState(() => _position = _settleAnim!.value);
      }
    });
    _syncFromSelected();
  }

  @override
  void didUpdateWidget(covariant SentimentSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected && !_isDragging) {
      _syncFromSelected();
    }
  }

  void _syncFromSelected() {
    if (widget.selected == null) {
      _position = 0.5;
      _hasInteracted = false;
    } else {
      switch (widget.selected!) {
        case Sentiment.negative:
          _position = 0.0;
          break;
        case Sentiment.neutral:
          _position = 0.5;
          break;
        case Sentiment.positive:
          _position = 1.0;
          break;
      }
      _hasInteracted = true;
    }
  }

  @override
  void dispose() {
    _settleController.dispose();
    super.dispose();
  }

  Sentiment _sentimentFor(double pos) {
    if (pos < 0.25) return Sentiment.negative;
    if (pos > 0.75) return Sentiment.positive;
    return Sentiment.neutral;
  }

  Color _colorAt(double pos) {
    if (pos < 0.5) {
      return Color.lerp(AppColors.negative, AppColors.neutral, pos * 2)!;
    }
    return Color.lerp(AppColors.neutral, AppColors.positive, (pos - 0.5) * 2)!;
  }

  void _updatePosition(double localX, double trackWidth) {
    final clamped = localX.clamp(0.0, trackWidth);
    setState(() {
      _position = clamped / trackWidth;
      _hasInteracted = true;
    });
    widget.onSelected(_sentimentFor(_position));
  }

  void _settleToNearest() {
    final targets = [0.0, 0.5, 1.0];
    double nearest = targets.first;
    double bestDist = (targets.first - _position).abs();
    for (final t in targets.skip(1)) {
      final d = (t - _position).abs();
      if (d < bestDist) {
        bestDist = d;
        nearest = t;
      }
    }
    _settleAnim = Tween<double>(begin: _position, end: nearest).animate(
      CurvedAnimation(parent: _settleController, curve: Curves.easeOutCubic),
    );
    _settleController.forward(from: 0).whenComplete(() {
      if (!mounted) return;
      widget.onSelected(_sentimentFor(nearest));
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final trackWidth = constraints.maxWidth - _trackHorizontalInset * 2;
        final handleX = _trackHorizontalInset + _position * trackWidth;
        final activeColor = _hasInteracted ? _colorAt(_position) : AppColors.border;

        return SizedBox(
          height: 110,
          child: Stack(
            children: [
              // Labels
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Label(
                      text: Sentiment.negative.label.toUpperCase(),
                      active: _hasInteracted &&
                          _sentimentFor(_position) == Sentiment.negative,
                      color: AppColors.negative,
                    ),
                    _Label(
                      text: Sentiment.neutral.label.toUpperCase(),
                      active: _hasInteracted &&
                          _sentimentFor(_position) == Sentiment.neutral,
                      color: AppColors.neutral,
                    ),
                    _Label(
                      text: Sentiment.positive.label.toUpperCase(),
                      active: _hasInteracted &&
                          _sentimentFor(_position) == Sentiment.positive,
                      color: AppColors.positive,
                    ),
                  ],
                ),
              ),
              // Drag area
              Positioned(
                left: 0,
                right: 0,
                top: 38,
                bottom: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragStart: (details) {
                    _settleController.stop();
                    _isDragging = true;
                    _updatePosition(
                      details.localPosition.dx - _trackHorizontalInset,
                      trackWidth,
                    );
                  },
                  onHorizontalDragUpdate: (details) {
                    _updatePosition(
                      details.localPosition.dx - _trackHorizontalInset,
                      trackWidth,
                    );
                  },
                  onHorizontalDragEnd: (_) {
                    _isDragging = false;
                    _settleToNearest();
                  },
                  onTapDown: (details) {
                    _settleController.stop();
                    _updatePosition(
                      details.localPosition.dx - _trackHorizontalInset,
                      trackWidth,
                    );
                    _settleToNearest();
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Track gradient
                      Positioned(
                        left: _trackHorizontalInset,
                        right: _trackHorizontalInset,
                        top: 14,
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.negative,
                                AppColors.neutral,
                                AppColors.positive,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: activeColor.withValues(alpha: 0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Tick marks
                      ...List.generate(3, (i) {
                        final tickPos = _trackHorizontalInset +
                            (i / 2) * trackWidth;
                        return Positioned(
                          left: tickPos - 1,
                          top: 12,
                          child: Container(
                            width: 2,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        );
                      }),
                      // Handle
                      AnimatedPositioned(
                        duration: _isDragging
                            ? Duration.zero
                            : const Duration(milliseconds: 0),
                        left: handleX - _handleSize / 2,
                        top: 18 - _handleSize / 2 + 4,
                        child: AnimatedScale(
                          scale: _isDragging ? 1.12 : 1.0,
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOut,
                          child: Container(
                            width: _handleSize,
                            height: _handleSize,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: activeColor,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: activeColor.withValues(alpha: 0.45),
                                  blurRadius: 14,
                                  spreadRadius: 1,
                                ),
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final bool active;
  final Color color;

  const _Label({
    required this.text,
    required this.active,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 240),
      style: TextStyle(
        fontSize: 11,
        letterSpacing: 1.4,
        fontWeight: active ? FontWeight.w800 : FontWeight.w600,
        color: active ? color : AppColors.textSecondary,
      ),
      child: Text(text),
    );
  }
}
