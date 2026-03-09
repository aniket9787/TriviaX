import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  
  // Store the arguments to use in button callbacks
  Map? _args;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );
    
    _scaleController.forward();
    
    // Get arguments after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = GoRouterState.of(context).extra as Map?;
      setState(() {
        _args = args;
      });
      
      final score = args?['score'] ?? 0;
      final total = args?['total'] ?? 100;
      final percentage = (score / total) * 100;
      
      if (percentage >= 70) {
        _confettiController.play();
      }
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use stored args or get fresh ones
    final args = _args ?? (GoRouterState.of(context).extra as Map?);
    
    final score = args?['score'] ?? 0;
    final total = args?['total'] ?? 100;
    final lives = args?['lives'] ?? 0;
    final isGameOver = args?['isGameOver'] ?? false;
    final difficulty = args?['difficulty']; // For API quizzes
    final isCustom = args?['isCustom'] ?? false; // For custom quizzes
    
    final percentage = (score / total) * 100;
    final isHighScore = percentage >= 70;
    final correctAnswers = score ~/ 10;
    final totalQuestions = total ~/ 10;
    final incorrectAnswers = totalQuestions - correctAnswers;

    // Determine colors based on performance
    Color primaryColor = isGameOver 
        ? Colors.red 
        : isHighScore 
            ? Colors.amber 
            : Colors.blue;
            
    Color gradientStart = isGameOver 
        ? Colors.red.shade400 
        : isHighScore 
            ? Colors.amber.shade400 
            : Colors.blue.shade400;
            
    Color gradientEnd = isGameOver 
        ? Colors.red.shade700 
        : isHighScore 
            ? Colors.orange.shade700 
            : Colors.purple.shade700;

    return Scaffold(
      body: Stack(
        children: [
          // Confetti overlay
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Colors.blue, Colors.green, Colors.orange, 
              Colors.purple, Colors.red, Colors.pink,
              Colors.amber, Colors.teal,
            ],
            numberOfParticles: 20,
            gravity: 0.1,
          ),
          
          // Main content
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        const Spacer(flex: 1),
                        
                        // Animated icon
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  primaryColor.withOpacity(0.3),
                                  primaryColor.withOpacity(0.1),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                            child: Icon(
                              isGameOver 
                                  ? Icons.sentiment_very_dissatisfied
                                  : isHighScore
                                      ? Icons.emoji_events
                                      : Icons.check_circle,
                              size: 60,
                              color: isGameOver 
                                  ? Colors.red
                                  : isHighScore
                                      ? Colors.amber
                                      : Colors.green,
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Title
                        Text(
                          isGameOver 
                              ? 'Game Over!'
                              : isHighScore
                                  ? 'Congratulations!'
                                  : 'Quiz Completed!',
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Subtitle
                        if (isHighScore && !isGameOver)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16, 
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '🏆 Trivia Champion! 🏆',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.amber.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        
                        if (isGameOver)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16, 
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Better luck next time!',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.red.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        
                        const SizedBox(height: 32),
                        
                        // Score card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [gradientStart, gradientEnd],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: primaryColor.withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Your Score',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.white70,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    '',
                                    style: GoogleFonts.poppins(
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black26,
                                          offset: Offset(2, 2),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '/ ',
                                    style: GoogleFonts.poppins(
                                      fontSize: 24,
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              
                              // Progress bar with percentage
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Performance',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.white70,
                                        ),
                                      ),
                                      Text(
                                        '%',
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: percentage / 100,
                                      backgroundColor: Colors.white.withOpacity(0.2),
                                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                      minHeight: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Stats cards in a row
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                'Correct',
                                '',
                                Colors.green,
                                Icons.check_circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                'Incorrect',
                                '',
                                Colors.red,
                                Icons.cancel,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                'Lives',
                                lives.toString(),
                                lives > 0 ? Colors.blue : Colors.grey,
                                Icons.favorite,
                              ),
                            ),
                          ],
                        ),
                        
                        const Spacer(flex: 2),
                        
                        // No buttons - just empty space
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade800
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
