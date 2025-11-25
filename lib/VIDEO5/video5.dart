import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:novstart/VIDEO5/fake_stream_service.dart';

final tickerProvider = StreamProvider((Ref ref) {
  final service = ref.read(timerServiceProvider);
  return service.tickWithError();
});

class TimerScreen extends ConsumerWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickAsync = ref.watch(tickerProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Timer'),
      ),
      body: Center(
        child: tickAsync.when(
            data: (count) => Text(
                  'Second elapsed: $count',
                  style: const TextStyle(fontSize: 32),
                ),
            error: (e, _) => Text('Error: $e'),
            loading: () => const CircularProgressIndicator()),
      ),
    );
  }
}
