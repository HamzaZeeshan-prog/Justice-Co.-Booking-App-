import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/lawyer.dart';

/// Reads lawyer records from the app's bundled JSON asset.
class LawyerRepository {
  const LawyerRepository();

  Future<List<Lawyer>> getLawyers() async {
    final jsonString = await rootBundle.loadString('../assets/data/lawyers.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;

    return jsonList
        .map((item) => Lawyer.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
