import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/review_card_model.dart';

class ReviewController extends GetxController {
  final RxInt currentSlide = 0.obs;

  final List<ReviewCardModel> homepageCards = const [
    ReviewCardModel(
      title: 'Total Reviews',
      value: '1,284',
      subtitle: '+12% this week',
      icon: Icons.reviews_rounded,
      gradient: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    ),
    ReviewCardModel(
      title: 'Avg Rating',
      value: '4.6',
      subtitle: 'Out of 5 stars',
      icon: Icons.star_rounded,
      gradient: [Color(0xFFEC4899), Color(0xFFF43F5E)],
    ),
    ReviewCardModel(
      title: 'Positive',
      value: '78%',
      subtitle: 'Sentiment trend',
      icon: Icons.trending_up_rounded,
      gradient: [Color(0xFF10B981), Color(0xFF06B6D4)],
    ),
    ReviewCardModel(
      title: 'Pending',
      value: '24',
      subtitle: 'Awaiting reply',
      icon: Icons.pending_actions_rounded,
      gradient: [Color(0xFFF59E0B), Color(0xFFEF4444)],
    ),
  ];

  final List<ReviewSlideModel> slides = const [
    ReviewSlideModel(
      title: 'Customer Insights',
      description:
          'Discover what your customers love and where you can improve. '
          'Real-time review analytics in one place.',
      icon: Icons.insights_rounded,
      gradient: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    ),
    ReviewSlideModel(
      title: 'Sentiment Analysis',
      description:
          'AI-powered sentiment tracking categorizes feedback as positive, '
          'neutral, or negative — automatically.',
      icon: Icons.psychology_rounded,
      gradient: [Color(0xFFEC4899), Color(0xFFF43F5E)],
    ),
    ReviewSlideModel(
      title: 'Response Manager',
      description:
          'Reply to reviews from a single dashboard with smart templates '
          'and team collaboration.',
      icon: Icons.forum_rounded,
      gradient: [Color(0xFF10B981), Color(0xFF06B6D4)],
    ),
  ];

  void next() {
    if (currentSlide.value < slides.length - 1) {
      currentSlide.value++;
    }
  }

  void previous() {
    if (currentSlide.value > 0) {
      currentSlide.value--;
    }
  }

  void jumpTo(int index) {
    currentSlide.value = index;
  }
}
