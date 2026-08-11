import 'dart:convert';

import 'package:flutter/services.dart';

class JsonReader {
  static Future<List> readJson() async {
    final json = await rootBundle.loadString(
      "assets/events_resources/json/events_data.json",
    );
    final data = await jsonDecode(json);
    return data;
  }
}
