import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/api/provider/api_provider.dart';

class ApiView extends ConsumerWidget {
  const ApiView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.invalidate(apiProviderProvider);
        },
      ),
      appBar: AppBar(title: Text("Api Screen")),
      body: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) {
          final provider = ref.watch(apiProviderProvider);

          return provider.when(
            skipLoadingOnRefresh: false,
            data: (data) {
              return data.isEmpty
                  ? Center(child: Text("List is emphty"))
                  : ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (BuildContext context, int index) {
                        final post = data[index];
                        return ListTile(
                          title: Text(post.title ?? ''),
                          subtitle: Text('data'),
                        );
                      },
                    );
            },
            error: (Object error, StackTrace stackTrace) {
              return Text(error.toString());
            },
            loading: () {
              return CircularProgressIndicator(color: Colors.amberAccent);
            },
          );
        },
      ),
    );
  }
}
