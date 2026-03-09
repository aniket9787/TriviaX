import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:triviax/features/admin/models/custom_question.dart';

final adminProvider = StateNotifierProvider<AdminNotifier, List<CustomQuestion>>((ref) {
  return AdminNotifier();
});

class AdminNotifier extends StateNotifier<List<CustomQuestion>> {
  AdminNotifier() : super([]) {
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final questionsJson = prefs.getStringList('custom_questions') ?? [];
      
      final questions = questionsJson
          .map((json) => CustomQuestion.fromJson(jsonDecode(json)))
          .toList();
      
      state = questions;
    } catch (e) {
      state = [];
    }
  }

  Future<void> saveQuestions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final questionsJson = state
          .map((q) => jsonEncode(q.toJson()))
          .toList();
      
      await prefs.setStringList('custom_questions', questionsJson);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> addQuestion(CustomQuestion question) async {
    if (state.length >= 10) {
      throw Exception('Maximum 10 questions allowed');
    }
    state = [...state, question];
    await saveQuestions();
  }

  Future<void> updateQuestion(String id, CustomQuestion updatedQuestion) async {
    state = state.map((q) => q.id == id ? updatedQuestion : q).toList();
    await saveQuestions();
  }

  Future<void> deleteQuestion(String id) async {
    state = state.where((q) => q.id != id).toList();
    await saveQuestions();
  }

  CustomQuestion? getQuestionById(String id) {
    try {
      return state.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }
}
