import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final CounterProvider = StateProvider((Ref ref) {
  return 0;
});

class StateproviderTutorial extends ConsumerWidget {
  const StateproviderTutorial({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('Build method loaded');
    return Scaffold(
      appBar: AppBar(title: Text('State Provider Tutorial')),
      floatingActionButton: IconButton(
          onPressed: () {
            ref.read(CounterProvider.notifier).state++;
          },
          icon: Icon(Icons.add)),
      body: Center(
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? child) {
            final Counter = ref.watch(CounterProvider);
            print('Consumer method loaded');
            return Text(Counter.toString());
          },
        ),
      ),
    );
  }
}
