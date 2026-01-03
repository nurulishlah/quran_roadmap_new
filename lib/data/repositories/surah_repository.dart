import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/surah.dart';

class SurahRepository {
  Future<List<Surah>> getSurahs() async {
    final String response = await rootBundle.loadString('assets/data/surahs.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Surah.fromJson(json)).toList();
  }
}
