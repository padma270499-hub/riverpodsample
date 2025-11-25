import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final DurationProvider = Provider((_) => const Duration(seconds: 2));

class animationscreen extends ConsumerStatefulWidget {
  const animationscreen({super.key});

  @override
  ConsumerState<animationscreen> createState() => _animationscreenState();
}

class _animationscreenState extends ConsumerState<animationscreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final Duration = ref.read(DurationProvider);
    _animationController = AnimationController(vsync: this, duration: Duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pulsing red circle')),
      body: Center(
        child: ScaleTransition(
          scale: _animationController.drive(Tween(begin: 0.5, end: 1.5)),
          child: const Icon(Icons.circle, size: 80, color: Colors.red),
        ),
      ),
    );
  }
}
