import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:infodesk/features/biletlar/bilet_question.dart';

class BiletRepository {
  const BiletRepository();

  static const _assetPath = 'assets/data/biletlar.json';
  static const _savedQuestionIdsKey = 'saved_question_ids';

  Future<Map<int, List<BiletQuestion>>> loadTickets() async {
    final jsonText = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(jsonText) as Map<String, dynamic>;
    final biletlar = decoded['biletlar'] as Map<String, dynamic>;
    final result = <int, List<BiletQuestion>>{};

    for (final entry in biletlar.entries) {
      final biletId = int.parse(entry.key);
      final items = entry.value as List<dynamic>;
      result[biletId] = items
          .map(
            (item) => BiletQuestion.fromJson(
              item as Map<String, dynamic>,
              biletId: biletId,
            ),
          )
          .toList();
    }

    return result;
  }

  Future<List<BiletQuestion>> loadTicket(int biletId) async {
    final tickets = await loadTickets();
    return tickets[biletId] ?? const [];
  }

  Future<List<BiletQuestion>> loadAllQuestions() async {
    final tickets = await loadTickets();
    final questions = tickets.values.expand((items) => items).toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    return questions;
  }

  Future<List<BiletQuestion>> loadRandomQuestions(int count) async {
    final questions = await loadAllQuestions();
    questions.shuffle(Random());
    return questions.take(count).toList();
  }

  Future<List<BiletQuestion>> loadFastPrepQuestions() async {
    final questions = await loadAllQuestions();
    final withImages = questions.where((q) => q.imageUrl != null).toList()
      ..shuffle(Random());
    final withoutImages = questions.where((q) => q.imageUrl == null).toList()
      ..shuffle(Random());

    return [...withImages.take(20), ...withoutImages.take(10)]
      ..shuffle(Random());
  }

  Future<List<BiletQuestion>> loadSavedQuestions() async {
    final savedIds = await loadSavedQuestionIds();
    if (savedIds.isEmpty) return const [];
    final allQuestions = await loadAllQuestions();
    return allQuestions
        .where((question) => savedIds.contains(question.id))
        .toList();
  }

  Future<Set<int>> loadSavedQuestionIds() async {
    final box = Hive.box('storage');
    final rawValue = box.get(_savedQuestionIdsKey);
    if (rawValue is List) {
      return rawValue.whereType<int>().toSet();
    }
    return <int>{};
  }

  Future<bool> isQuestionSaved(int questionId) async {
    final ids = await loadSavedQuestionIds();
    return ids.contains(questionId);
  }

  Future<bool> toggleSavedQuestion(int questionId) async {
    final box = Hive.box('storage');
    final ids = await loadSavedQuestionIds();
    final isSaved = ids.contains(questionId);
    if (isSaved) {
      ids.remove(questionId);
    } else {
      ids.add(questionId);
    }
    await box.put(_savedQuestionIdsKey, ids.toList()..sort());
    return !isSaved;
  }
}
