import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:triviax/shared/models/question_model.dart';
import 'package:triviax/features/quiz/models/quiz_state.dart';
import 'package:triviax/features/admin/providers/admin_provider.dart';

final quizProvider = StateNotifierProvider.family<QuizNotifier, QuizState, String>(
  (ref, quizId) => QuizNotifier(ref: ref, quizId: quizId),
);

class QuizNotifier extends StateNotifier<QuizState> {
  QuizNotifier({required this.ref, required this.quizId}) 
      : super(QuizState.initial());

  final Ref ref;
  final String quizId;

  Future<void> loadApiQuestions(String difficulty) async {
    state = state.copyWith(status: QuizStatus.loading);
    
    try {
      final response = await http.get(
        Uri.parse('https://the-trivia-api.com/api/questions?limit=10&difficulty=')
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final questions = data.map((q) => Question.fromApiJson(q)).toList();
        
        state = state.copyWith(
          questions: questions,
          currentQuestionIndex: 0,
          score: 0,
          lives: 3,
          selectedAnswer: null,
          isAnswerSelected: false,
          status: QuizStatus.loaded,
        );
      } else {
        state = state.copyWith(
          status: QuizStatus.initial,
          errorMessage: 'Failed to load questions',
        );
      }
    } catch (e) {
      state = state.copyWith(
        status: QuizStatus.initial,
        errorMessage: 'Network error: ',
      );
    }
  }

  Future<void> loadCustomQuestions() async {
    state = state.copyWith(status: QuizStatus.loading);
    
    final customQuestions = ref.read(adminProvider);
    
    if (customQuestions.isEmpty) {
      state = state.copyWith(
        status: QuizStatus.initial,
        errorMessage: 'No custom questions available',
      );
      return;
    }
    
    final questions = customQuestions
        .map((cq) => cq.toQuizQuestion())
        .toList();
    
    state = state.copyWith(
      questions: questions,
      currentQuestionIndex: 0,
      score: 0,
      lives: 3,
      selectedAnswer: null,
      isAnswerSelected: false,
      status: QuizStatus.loaded,
    );
  }

  void selectAnswer(String answer) {
    if (state.isAnswerSelected || state.isGameOver) return;
    
    final currentQuestion = state.currentQuestion;
    final isCorrect = answer == currentQuestion.correctAnswer;
    
    int newScore = state.score;
    int newLives = state.lives;
    
    if (isCorrect) {
      newScore += 10;
    } else {
      newLives -= 1;
    }
    
    state = state.copyWith(
      selectedAnswer: answer,
      isAnswerSelected: true,
      score: newScore,
      lives: newLives,
    );

    if (newLives <= 0) {
      state = state.copyWith(status: QuizStatus.gameOver);
    }
  }

  void nextQuestion() {
    if (state.currentQuestionIndex < state.questions.length - 1) {
      state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
        selectedAnswer: null,
        isAnswerSelected: false,
      );
    } else {
      state = state.copyWith(status: QuizStatus.completed);
    }
  }

  void skipQuestion() {
    if (state.isAnswerSelected || state.isGameOver) return;
    
    state = state.copyWith(
      score: state.score - 5,
      isAnswerSelected: true,
    );
    
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        nextQuestion();
      }
    });
  }

  void resetQuiz() {
    state = QuizState.initial();
  }
}
