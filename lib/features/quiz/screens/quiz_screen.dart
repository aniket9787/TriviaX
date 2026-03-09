import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:triviax/features/quiz/providers/quiz_provider.dart';
import 'package:triviax/features/quiz/models/quiz_state.dart';
import 'package:triviax/features/quiz/widgets/life_indicator.dart';
import 'package:triviax/features/quiz/widgets/option_card.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final String? difficulty;
  final bool isCustom;

  const QuizScreen({
    super.key,
    this.difficulty,
    this.isCustom = false,
  });

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  final String quizId = DateTime.now().millisecondsSinceEpoch.toString();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.isCustom) {
        ref.read(quizProvider(quizId).notifier).loadCustomQuestions();
      } else if (widget.difficulty != null) {
        ref.read(quizProvider(quizId).notifier).loadApiQuestions(widget.difficulty!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizState = ref.watch(quizProvider(quizId));
    final quizNotifier = ref.read(quizProvider(quizId).notifier);

    // Handle different states
    if (quizState.status == QuizStatus.loading) {
      return _buildLoadingScreen();
    }

    if (quizState.errorMessage != null) {
      return _buildErrorScreen(quizState.errorMessage!);
    }

    if (quizState.questions.isEmpty) {
      return _buildEmptyScreen();
    }

    // Check for game over or completed
    if (quizState.isGameOver) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.push('/result', extra: {
          'score': quizState.score,
          'total': quizState.maxScore,
          'lives': quizState.lives,
          'isGameOver': true,
        });
      });
      return const SizedBox.shrink();
    }

    if (quizState.isQuizCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.push('/result', extra: {
          'score': quizState.score,
          'total': quizState.maxScore,
          'lives': quizState.lives,
          'isGameOver': false,
        });
      });
      return const SizedBox.shrink();
    }

    final currentQuestion = quizState.currentQuestion;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Question /',
          style: GoogleFonts.poppins(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (quizState.currentQuestionIndex + 1) / quizState.totalQuestions,
            backgroundColor: Colors.white24,
            valueColor: AlwaysStoppedAnimation<Color>(
              quizState.lives == 3
                  ? Colors.green
                  : quizState.lives == 2
                      ? Colors.orange
                      : Colors.red,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Lives and Score
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LifeIndicator(lives: quizState.lives),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Score: ',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              // Category Chip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  currentQuestion.category,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              
              // Question Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Text(
                  currentQuestion.question,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),
              
              // Options Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.6,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: currentQuestion.shuffledOptions.length,
                  itemBuilder: (context, index) {
                    final option = currentQuestion.shuffledOptions[index];
                    return OptionCard(
                      option: option,
                      isSelected: quizState.selectedAnswer == option,
                      isCorrect: option == currentQuestion.correctAnswer,
                      showResult: quizState.isAnswerSelected,
                      onTap: quizState.isAnswerSelected
                          ? null
                          : () => quizNotifier.selectAnswer(option),
                    );
                  },
                ),
              ),
              
              // Next/Skip Buttons
              if (quizState.isAnswerSelected) ...[
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: quizNotifier.nextQuestion,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    quizState.currentQuestionIndex == quizState.totalQuestions - 1
                        ? 'Finish Quiz'
                        : 'Next Question',
                    style: GoogleFonts.poppins(fontSize: 16),
                  ),
                ),
              ] else ...[
                const SizedBox(height: 16),
                TextButton(
                  onPressed: quizNotifier.skipQuestion,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(double.infinity, 40),
                  ),
                  child: Text(
                    'Skip Question (-5 points)',
                    style: GoogleFonts.poppins(
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      appBar: AppBar(title: Text('Loading Quiz...', style: GoogleFonts.poppins())),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Fetching questions...'),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorScreen(String error) {
    return Scaffold(
      appBar: AppBar(title: Text('Error', style: GoogleFonts.poppins())),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 20),
              Text(
                error,
                style: GoogleFonts.poppins(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyScreen() {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz', style: GoogleFonts.poppins())),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.quiz_outlined, size: 60, color: Colors.grey),
              const SizedBox(height: 20),
              Text(
                widget.isCustom 
                    ? 'No custom questions available. Please create some in Admin mode.'
                    : 'No questions available',
                style: GoogleFonts.poppins(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
