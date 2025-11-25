import 'dart:async';
import 'dart:math';

class FakeApiService {
  Future<String> fetchgreeting() async {
    await Future.delayed(const Duration(seconds: 2));
    if (Random().nextDouble() < 0.3) {
      throw Exception('Failed to fetch greeting');
    }
    return 'Hello from Async';
  }
}
