import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final TextProvider = StateProvider((Ref ref) {
  return '';
});

class StatefulConsumerTutorial extends ConsumerStatefulWidget {
  const StatefulConsumerTutorial({super.key});

  @override
  ConsumerState<StatefulConsumerTutorial> createState() =>
      _StatefulConsumerTutorialState();
}

class _StatefulConsumerTutorialState
    extends ConsumerState<StatefulConsumerTutorial> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // TODO: implement initState

    _controller = TextEditingController();
    _controller.addListener(() {
      ref.read(TextProvider.notifier).state = _controller.text;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = ref.watch(TextProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Text Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: _controller,
            ),
            const SizedBox(height: 20),
            Text('You Typed: $text'),
          ],
        ),
      ),
    );
  }
}
