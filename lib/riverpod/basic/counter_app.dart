// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counter = StateProvider((ref) {
  return 0;
});

final switchValueProvider = StateProvider((ref) {
  return false;
});

class CounterExample extends ConsumerWidget {
  const CounterExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('build entire widget');

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Consumer(
                builder: (context, ref, child) {
                  print('build text widget');
                  final count = ref.watch(counter);
                  return Text('$count');
                },
              ),
              ElevatedButton(
                onPressed: () {
                  ref.read(counter.notifier).state++;
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width - 100, 55),
                ),
                child: Text('+'),
              ),

              Consumer(
                builder: (context, ref, child) {
                  print('rebuild switch widget');
                  final switchValue = ref.watch(switchValueProvider);
                  return Switch(
                    value: switchValue,
                    onChanged: (value) {
                      ref.read(switchValueProvider.notifier).state = value;
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
