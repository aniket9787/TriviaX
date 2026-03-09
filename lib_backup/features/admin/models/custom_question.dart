import 'package:equatable/equatable.dart';
import 'package:triviax/shared/models/question_model.dart';

class CustomQuestion extends Equatable {
  final String id;
  final String question;
  final List<String> options;
  final List<int> correctOptionIndices;
  final String category;
  final DateTime createdAt;

  const CustomQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctOptionIndices,
    required this.category,
    required this.createdAt,
  });

  factory CustomQuestion.create({
    required String question,
    required List<String> options,
    required List<int> correctOptionIndices,
    String category = 'Custom',
  }) {
    return CustomQuestion(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      question: question,
      options: options,
      correctOptionIndices: correctOptionIndices,
      category: category,
      createdAt: DateTime.now(),
    );
  }

  Question toQuizQuestion() {
    final correctAnswers = correctOptionIndices.map((index) => options[index]).toList();
    final incorrectAnswers = options.asMap().entries
        .where((entry) => !correctOptionIndices.contains(entry.key))
        .map((entry) => entry.value)
        .toList();

    final allOptions = List<String>.from(options)..shuffle();

    return Question(
      id: id,
      category: category,
      question: question,
      correctAnswer: correctAnswers.join(', '),
      incorrectAnswers: incorrectAnswers,
      difficulty: 'custom',
      shuffledOptions: allOptions,
      isCustom: true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctOptionIndices': correctOptionIndices,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory CustomQuestion.fromJson(Map<String, dynamic> json) {
    return CustomQuestion(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      correctOptionIndices: List<int>.from(json['correctOptionIndices']),
      category: json['category'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  @override
  List<Object?> get props => [id, question, options, correctOptionIndices];
}
