import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final sliderProvider = StateProvider((ref) {
  return 0.0;
});

class SliderExanple extends ConsumerWidget {
  const SliderExanple({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    log('widget tree rebuild');
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer(
              builder: (context, ref, child) {
                log('container and slider rebuilds');
                final sliderValue = ref.watch(sliderProvider);
                return Column(
                  children: [
                    Container(
                      height: 200,
                      width: 200,
                      color: Colors.red.withValues(alpha: sliderValue),
                    ),
                    Slider(
                      min: 0.0,
                      max: 1,
                      value: sliderValue,
                      onChanged: (val) {
                        ref.read(sliderProvider.notifier).state = val;
                        log(sliderValue.toString());
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
