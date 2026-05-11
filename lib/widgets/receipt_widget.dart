import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/sentiment_model.dart';
import 'torn_paper_clipper.dart';

class ReceiptWidget extends StatelessWidget {
  final String customerName;
  final Sentiment? sentiment;
  final String comment;
  final String referenceId;

  const ReceiptWidget({
    super.key,
    required this.customerName,
    required this.sentiment,
    required this.comment,
    required this.referenceId,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const TornPaperClipper(toothWidth: 14, toothHeight: 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 36),
        decoration: BoxDecoration(
          color: const Color(0xFFFDFCF8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 22,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.receipt_long_rounded,
                    color: AppColors.primary, size: 28),
                const SizedBox(width: 8),
                const Text(
                  'REVIEW RECEIPT',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.5,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Center(
              child: Text(
                '— Thank you for your feedback —',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  fontFamily: 'monospace',
                ),
              ),
            ),
            const SizedBox(height: 18),
            const _DashedDivider(),
            const SizedBox(height: 14),
            _row('Customer', customerName.isEmpty ? '—' : customerName),
            _row('Reference', '#$referenceId'),
            _row('Date', _formattedDate()),
            if (sentiment != null) _row('Sentiment', sentiment!.label),
            const SizedBox(height: 14),
            const _DashedDivider(),
            const SizedBox(height: 14),
            if (comment.isNotEmpty) ...[
              const Text(
                'COMMENT',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  letterSpacing: 1.6,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 6),
              Text(
                comment,
                style: const TextStyle(
                    fontSize: 13, height: 1.5, fontFamily: 'monospace'),
              ),
              const SizedBox(height: 14),
              const _DashedDivider(),
              const SizedBox(height: 14),
            ],
            if (sentiment != null)
              Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: sentiment!.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(sentiment!.icon, color: sentiment!.color, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        sentiment!.label,
                        style: TextStyle(
                          color: sentiment!.color,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 14),
            // Faux barcode
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 36,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(40, (i) {
                    final w = (i % 4 == 0)
                        ? 2.4
                        : (i % 3 == 0)
                            ? 1.8
                            : (i.isEven)
                                ? 1.2
                                : 0.8;
                    return Container(
                      width: w,
                      height: 36,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      color: Colors.black,
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 4),
            const Center(
              child: Text(
                'BR-2400-RV',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 3,
                  fontFamily: 'monospace',
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
                fontFamily: 'monospace',
              ),
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
      );

  static String _formattedDate() {
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${now.year}-${two(now.month)}-${two(now.day)} ${two(now.hour)}:${two(now.minute)}';
  }
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const dashWidth = 4.0;
        const dashSpace = 4.0;
        final dashCount = (constraints.maxWidth / (dashWidth + dashSpace)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            dashCount,
            (_) => Container(
              width: dashWidth,
              height: 1,
              color: AppColors.textSecondary.withValues(alpha: 0.4),
            ),
          ),
        );
      },
    );
  }
}
