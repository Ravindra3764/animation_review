import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/submission_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import 'pages/customer_info_page.dart';
import 'pages/sentiment_page.dart';
import 'pages/receipt_page.dart';

class SubmissionPanelScreen extends StatefulWidget {
  const SubmissionPanelScreen({super.key});

  @override
  State<SubmissionPanelScreen> createState() => _SubmissionPanelScreenState();
}

class _SubmissionPanelScreenState extends State<SubmissionPanelScreen> {
  final PageController _pageController = PageController();
  late final SubmissionController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(SubmissionController());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _animateTo(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 480),
      curve: Curves.easeInOutCubic,
    );
  }

  void _next() {
    if (_controller.currentPage.value < SubmissionController.totalPages - 1) {
      final next = _controller.currentPage.value + 1;
      _animateTo(next);
      if (next == SubmissionController.totalPages - 1) {
        _controller.generateReceipt();
      }
    }
  }

  void _back() {
    if (_controller.currentPage.value > 0) {
      _animateTo(_controller.currentPage.value - 1);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  bool get _canAdvance {
    final page = _controller.currentPage.value;
    if (page == 0) return _controller.customerName.value.trim().isNotEmpty;
    if (page == 1) return _controller.selectedSentiment.value != null;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: _back,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'Submit Review',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const _StepProgress(),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => _controller.currentPage.value = i,
                children: const [
                  CustomerInfoPage(),
                  SentimentPage(),
                  ReceiptPage(),
                ],
              ),
            ),
            Obx(() {
              final page = _controller.currentPage.value;
              if (page == SubmissionController.totalPages - 1) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: PrimaryButton(
                      label: 'Done',
                      icon: Icons.check_rounded,
                      onPressed: () {
                        _controller.reset();
                        Navigator.of(context).maybePop();
                      },
                    ),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Row(
                  children: [
                    PrimaryButton(
                      label: 'Back',
                      icon: Icons.arrow_back_rounded,
                      onPressed: _back,
                      outlined: true,
                    ),
                    const Spacer(),
                    PrimaryButton(
                      label: 'Next',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: _canAdvance ? _next : null,
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _StepProgress extends StatelessWidget {
  const _StepProgress();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubmissionController>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Obx(
        () => Row(
          children: List.generate(SubmissionController.totalPages, (i) {
            final active = controller.currentPage.value >= i;
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(
                    right: i < SubmissionController.totalPages - 1 ? 6 : 0),
                height: 4,
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
