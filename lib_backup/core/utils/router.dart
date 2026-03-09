import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:triviax/features/splash/splash_screen.dart';
import 'package:triviax/features/quiz/screens/home_screen.dart';
import 'package:triviax/features/quiz/screens/quiz_screen.dart';
import 'package:triviax/features/quiz/screens/result_screen.dart';
import 'package:triviax/features/admin/screens/admin_dashboard.dart';
import 'package:triviax/features/admin/screens/create_question_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/quiz/:difficulty',
        name: 'quiz',
        builder: (context, state) {
          final difficulty = state.pathParameters['difficulty'] ?? 'easy';
          return QuizScreen(difficulty: difficulty);
        },
      ),
      GoRoute(
        path: '/custom-quiz',
        name: 'customQuiz',
        builder: (context, state) => const QuizScreen(isCustom: true),
      ),
      GoRoute(
        path: '/result',
        name: 'result',
        builder: (context, state) => const ResultScreen(),
      ),
      GoRoute(
        path: '/admin',
        name: 'admin',
        builder: (context, state) => const AdminDashboard(),
      ),
      GoRoute(
        path: '/admin/create',
        name: 'createQuestion',
        builder: (context, state) => const CreateQuestionScreen(),
      ),
      GoRoute(
        path: '/admin/edit/:id',
        name: 'editQuestion',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return CreateQuestionScreen(questionId: id);
        },
      ),
    ],
  );
});
