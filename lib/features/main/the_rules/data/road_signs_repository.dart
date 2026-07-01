import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:infodesk/features/main/the_rules/data/models/road_sign_models.dart';

@injectable
class RoadSignsRepository {
  Future<List<RoadSignCategory>> getRoadSigns() async {
    final rawData = await rootBundle.loadString('assets/uz/dorojnie/znaki.json');
    final decoded = jsonDecode(rawData);
    if (decoded is! Map<String, dynamic> || decoded['categories'] is! List) {
      throw const FormatException('Invalid road signs data format');
    }

    final categories = (decoded['categories'] as List)
        .whereType<Map<String, dynamic>>()
        .map((category) => RoadSignCategory.fromJson(category))
        .toList();
        
    return categories;
  }
}

