// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class AppState {
  final double sliderValue;
  final bool showPassword;
  AppState({required this.sliderValue, required this.showPassword});

  AppState copyWith({double? sliderValue, bool? showPassword}) {
    return AppState(
      sliderValue: sliderValue ?? this.sliderValue,
      showPassword: showPassword ?? this.showPassword,
    );
  }
}

final multipleStateProvider = StateProvider<AppState>((ref) {
  return AppState(sliderValue: 0.0, showPassword: false);
});

class MultipleStateExample extends ConsumerWidget {
  const MultipleStateExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer(
          builder: (context, ref, child) {
            final sliderValue = ref.watch(multipleStateProvider);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 200,
                  width: 200,
                  color: Colors.red.withValues(alpha: sliderValue.sliderValue),
                ),
                Slider(
                  min: 0.0,
                  max: 1,
                  value: sliderValue.sliderValue,
                  onChanged: (val) {
                    final stateProvder = ref.read(
                      multipleStateProvider.notifier,
                    );

                    stateProvder.state = stateProvder.state.copyWith(
                      sliderValue: val,
                    );
                    log(sliderValue.sliderValue.toString());
                  },
                ),

                Switch(
                  value: sliderValue.showPassword,
                  onChanged: (val) {
                    final stateProvder = ref.read(
                      multipleStateProvider.notifier,
                    );

                    stateProvder.state = stateProvder.state.copyWith(
                      showPassword: val,
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
