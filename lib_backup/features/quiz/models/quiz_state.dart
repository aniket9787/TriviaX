import 'package:equatable/equatable.dart';
import 'package:triviax/shared/models/question_model.dart';

enum QuizStatus { initial, loading, loaded, completed, gameOver }

class QuizState extends Equatable {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int score;
  final int lives;
  final String? selectedAnswer;
  final bool isAnswerSelected;
  final QuizStatus status;
  final String? errorMessage;

  const QuizState({
    required this.questions,
    required this.currentQuestionIndex,
    required this.score,
    required this.lives,
    this.selectedAnswer,
    this.isAnswerSelected = false,
    this.status = QuizStatus.initial,
    this.errorMessage,
  });

  factory QuizState.initial() {
    return const QuizState(
      questions: [],
      currentQuestionIndex: 0,
      score: 0,
      lives: 3,
      status: QuizStatus.initial,
    );
  }

  QuizState copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    int? score,
    int? lives,
    String? selectedAnswer,
    bool? isAnswerSelected,
    QuizStatus? status,
    String? errorMessage,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      lives: lives ?? this.lives,
      selectedAnswer: selectedAnswer,
      isAnswerSelected: isAnswerSelected ?? this.isAnswerSelected,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  Question get currentQuestion => questions[currentQuestionIndex];
  
  bool get isQuizCompleted => status == QuizStatus.completed;
  
  bool get isGameOver => lives <= 0;
  
  int get totalQuestions => questions.length;
  
  int get maxScore => totalQuestions * 10;

  @override
  List<Object?> get props => [
        questions,
        currentQuestionIndex,
        score,
        lives,
        selectedAnswer,
        isAnswerSelected,
        status,
        errorMessage,
      ];
}
