import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'state_notifier_example.dart';

class StateNotifierExampleScreen extends ConsumerWidget {
  const StateNotifierExampleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    log('entire widget');
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              onChanged: (value) {
                final searchNotifier = ref.read(stateNotifierProvider.notifier);
                searchNotifier.search(value);
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final searchNotifier = ref.watch(stateNotifierProvider);
                return Text(searchNotifier.search);
              },
            ),

            Consumer(
              builder: (_, ref, child) {
                final switchNotifier = ref.watch(stateNotifierProvider);
                return Switch(
                  value: switchNotifier.switchValue,
                  onChanged: (value) {
                    final switchNotifier = ref.read(
                      stateNotifierProvider.notifier,
                    );
                    switchNotifier.updateSwitch(value);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
