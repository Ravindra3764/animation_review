import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

enum Sentiment { positive, neutral, negative }

extension SentimentX on Sentiment {
  String get label {
    switch (this) {
      case Sentiment.positive:
        return 'Positive';
      case Sentiment.neutral:
        return 'Neutral';
      case Sentiment.negative:
        return 'Negative';
    }
  }

  Color get color {
    switch (this) {
      case Sentiment.positive:
        return AppColors.positive;
      case Sentiment.neutral:
        return AppColors.neutral;
      case Sentiment.negative:
        return AppColors.negative;
    }
  }

  IconData get icon {
    switch (this) {
      case Sentiment.positive:
        return Icons.sentiment_very_satisfied_rounded;
      case Sentiment.neutral:
        return Icons.sentiment_neutral_rounded;
      case Sentiment.negative:
        return Icons.sentiment_very_dissatisfied_rounded;
    }
  }
}
