import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/api/service/service.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/basic/counter_app.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/basic/multiple_state_example.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/basic/provider.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/basic/slider_exanple.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/basic/stateNotifierExample/screen.dart';

import 'riverpod/api/view/api_view.dart';
import 'riverpod/todo/views/todo_screen.dart';

void main() {
  ApiService().getPosts();

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter State managements',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      ),
      home: ApiView(),
    );
  }
}
