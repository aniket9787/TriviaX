import 'package:equatable/equatable.dart';

class Question extends Equatable {
  final String id;
  final String category;
  final String question;
  final String correctAnswer;
  final List<String> incorrectAnswers;
  final String difficulty;
  final List<String> shuffledOptions;
  final bool isCustom;

  const Question({
    required this.id,
    required this.category,
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
    required this.difficulty,
    required this.shuffledOptions,
    this.isCustom = false,
  });

  factory Question.fromApiJson(Map<String, dynamic> json) {
    final incorrect = List<String>.from(json['incorrectAnswers']);
    final correct = json['correctAnswer'] as String;
    final options = [...incorrect, correct]..shuffle();
    
    return Question(
      id: json['id'],
      category: json['category'] ?? 'General',
      question: json['question'],
      correctAnswer: correct,
      incorrectAnswers: incorrect,
      difficulty: json['difficulty'] ?? 'easy',
      shuffledOptions: options,
    );
  }

  @override
  List<Object?> get props => [id, question, correctAnswer, difficulty];
}
