// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:flutter_state_managments_and_architectures/riverpod/api/model/apimodel.dart';
import 'package:flutter_state_managments_and_architectures/riverpod/api/service/service.dart';

part 'api_provider.g.dart';

final apiProvider = Provider<ApiService>((ref) {
  return ApiService();
});

@riverpod
class ApiProvider extends _$ApiProvider {
  @override
  Future<List<Apimodel>> build() async {
    final api = ref.read(apiProvider);

    return api.getPosts();
  }
}
