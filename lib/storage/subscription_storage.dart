import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionStorage {
  static const _key = 'is_purchased';

  Future<bool> isPurchased() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  Future<void> setPurchased(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}
