import 'package:get/get.dart';
import '../models/sentiment_model.dart';

class SubmissionController extends GetxController {
  final RxInt currentPage = 0.obs;
  final Rx<Sentiment?> selectedSentiment = Rx<Sentiment?>(null);
  final RxString comment = ''.obs;
  final RxString customerName = ''.obs;
  final RxBool receiptGenerated = false.obs;

  static const int totalPages = 3;

  void next() {
    if (currentPage.value < totalPages - 1) {
      currentPage.value++;
    }
  }

  void previous() {
    if (currentPage.value > 0) {
      currentPage.value--;
    }
  }

  void selectSentiment(Sentiment sentiment) {
    selectedSentiment.value = sentiment;
  }

  void updateComment(String value) => comment.value = value;
  void updateName(String value) => customerName.value = value;

  void generateReceipt() {
    receiptGenerated.value = true;
  }

  void reset() {
    currentPage.value = 0;
    selectedSentiment.value = null;
    comment.value = '';
    customerName.value = '';
    receiptGenerated.value = false;
  }
}
