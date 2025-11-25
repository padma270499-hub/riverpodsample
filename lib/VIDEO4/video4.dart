import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:novstart/VIDEO4/fake_api_service.dart';

final fakeApiProvider = Provider((_) => FakeApiService());

final GreetingFutureProvider = FutureProvider((Ref ref) async {
  final service = ref.read(fakeApiProvider);
  return await service.fetchgreeting();
});

class GreetingScreen extends ConsumerWidget {
  const GreetingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncGreeting = ref.watch(GreetingFutureProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Async Greeting'),
      ),
      body: Center(
        child: AsyncGreeting.when(
          data: (greeting) => Text(
            greeting,
            style: const TextStyle(fontSize: 24),
          ),
          error: (error, StackTrace) => Text(error.toString()),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
