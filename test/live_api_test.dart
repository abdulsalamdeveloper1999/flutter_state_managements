@Tags(['live'])
library;

// run only when you opt in
import 'dart:convert';
import 'package:test/test.dart';
import 'package:http/http.dart' as http;

void main() {
  test(
    'GET /todos returns data (live)',
    timeout: const Timeout(Duration(seconds: 20)),
    () async {
      final res = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/todos'),
      );
      expect(res.statusCode, 200);
      final data = jsonDecode(res.body) as List;
      expect(data, isNotEmpty);
    },
    // Guard behind env flag, so it doesn't run on CI by accident:
    skip: !const bool.fromEnvironment('LIVE_TESTS'),
  );
}
