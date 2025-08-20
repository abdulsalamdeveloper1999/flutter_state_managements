import 'dart:convert';
import 'dart:developer';

import 'package:flutter_state_managments_and_architectures/riverpod/api/model/apimodel.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String api = "https://jsonplaceholder.typicode.com/posts";

  Future<List<Apimodel>> getPosts() async {
    List<Apimodel> posts = [];
    try {
      final res = await http.get(Uri.parse(api));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List;
        for (var item in data) {
          posts.add(Apimodel.fromMap(item));
        }

        return posts;
      } else {
        return [];
      }
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}
