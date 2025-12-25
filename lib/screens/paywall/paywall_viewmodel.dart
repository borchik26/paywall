import 'package:flutter/foundation.dart';
import '../../storage/subscription_storage.dart';

class PaywallViewModel {
  final SubscriptionStorage _storage = SubscriptionStorage();

  final ValueNotifier<bool> isLoading = ValueNotifier(false);
  final ValueNotifier<String?> error = ValueNotifier(null);

  Future<bool> purchase(String planId) async {
    if (isLoading.value) return false;

    isLoading.value = true;
    error.value = null;

    try {
      await Future.delayed(const Duration(seconds: 2));
      await _storage.setPurchased(true);
      return true;
    } catch (e) {
      error.value = 'Ошибка покупки';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void dispose() {
    isLoading.dispose();
    error.dispose();
  }
}
