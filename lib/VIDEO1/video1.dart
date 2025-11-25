import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final staticStringProvider = Provider((Ref ref) {
  return 'Hello world!';
});

final intProvider = Provider((Ref ref) {
  return '14';
});

final doubleProvider = Provider((Ref ref) {
  return '26.66!';
});

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(staticStringProvider);
    final resultint = ref.watch(intProvider);
    final resultdouble = ref.watch(doubleProvider);
    return Scaffold(
      body: Center(
        child: Text(result + resultint + resultdouble),
      ),
    );
  }
}
