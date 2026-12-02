import 'package:flutter/services.dart';

class GenresLoader {
  static Future<List<String>> load() async {
    final raw = await rootBundle.loadString('assets/data/genres.txt');
    return raw
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }
}