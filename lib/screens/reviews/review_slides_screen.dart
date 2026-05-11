import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/review_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../models/review_card_model.dart';
import '../../widgets/primary_button.dart';

class ReviewSlidesScreen extends StatefulWidget {
  const ReviewSlidesScreen({super.key});

  @override
  State<ReviewSlidesScreen> createState() => _ReviewSlidesScreenState();
}

class _ReviewSlidesScreenState extends State<ReviewSlidesScreen> {
  final PageController _pageController = PageController();
  late final ReviewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<ReviewController>();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_controller.currentSlide.value < _controller.slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 480),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _back() {
    if (_controller.currentSlide.value > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 480),
        curve: Curves.easeInOutCubic,
      );
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final slides = _controller.slides;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: _back,
        ),
        title: const Text(
          'Explore',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _controller.jumpTo,
                itemCount: slides.length,
                itemBuilder: (context, i) => _SlideCard(slide: slides[i]),
              ),
            ),
            _Indicator(controller: _controller),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Obx(() {
                final current = _controller.currentSlide.value;
                final isLast = current == slides.length - 1;
                return Row(
                  children: [
                    PrimaryButton(
                      label: 'Back',
                      icon: Icons.arrow_back_rounded,
                      onPressed: current == 0 ? null : _back,
                      outlined: true,
                    ),
                    const Spacer(),
                    PrimaryButton(
                      label: isLast ? 'Done' : 'Next',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: isLast
                          ? () => Navigator.of(context).maybePop()
                          : _next,
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideCard extends StatelessWidget {
  final ReviewSlideModel slide;

  const _SlideCard({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: slide.gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: slide.gradient.last.withValues(alpha: 0.32),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(slide.icon, color: Colors.white, size: 32),
            ),
            const Spacer(),
            Text(
              slide.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              slide.description,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Indicator extends StatelessWidget {
  final ReviewController controller;

  const _Indicator({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(controller.slides.length, (i) {
          final active = controller.currentSlide.value == i;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: active ? 24 : 8,
            decoration: BoxDecoration(
              color: active ? AppColors.primary : AppColors.border,
              borderRadius: BorderRadius.circular(8),
            ),
          );
        }),
      ),
    );
  }
}
