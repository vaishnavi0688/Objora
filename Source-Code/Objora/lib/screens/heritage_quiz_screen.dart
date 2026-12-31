import 'package:flutter/material.dart';

/// A single multiple-choice question for the heritage knowledge quiz.
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

/// Interactive heritage knowledge quiz with multiple-choice questions,
/// instant answer validation, live scoring, and a results summary.
class HeritageQuizScreen extends StatefulWidget {
  const HeritageQuizScreen({super.key});

  @override
  State<HeritageQuizScreen> createState() => _HeritageQuizScreenState();
}

class _HeritageQuizScreenState extends State<HeritageQuizScreen> {
  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      question: 'Which Chola king built the Brihadeeswarar Temple in Thanjavur?',
      options: [
        'Raja Raja Chola I',
        'Karikala Chola',
        'Narasimhavarman II',
        'Krishnadevaraya',
      ],
      correctIndex: 0,
      explanation:
          'King Raja Raja Chola I built the Brihadeeswarar Temple in 1010 CE. It is now a UNESCO World Heritage Site.',
    ),
    QuizQuestion(
      question: 'Where is the famous Meenakshi Amman Temple located?',
      options: [
        'Thanjavur',
        'Mahabalipuram',
        'Madurai',
        'Kanchipuram',
      ],
      correctIndex: 2,
      explanation:
          'The Meenakshi Amman Temple is in Madurai and is famous for its tall, colorful gateway towers called gopurams.',
    ),
    QuizQuestion(
      question: 'Which metal-casting technique was used to make Chola Bronze Nataraja statues?',
      options: [
        'Stone carving',
        'Lost-wax casting',
        'Glass blowing',
        'Wood inlay',
      ],
      correctIndex: 1,
      explanation:
          'Chola artists used the lost-wax casting method to pour melted bronze into clay molds, creating very fine details.',
    ),
    QuizQuestion(
      question: 'What did excavations at Keeladi discover on black-and-red ware pottery?',
      options: [
        'Roman gold rings',
        'Mughal paintings',
        'Tamil-Brahmi script inscriptions',
        'Marble tiles',
      ],
      correctIndex: 2,
      explanation:
          'Keeladi pottery had Tamil-Brahmi letters scratched into it, showing early literacy over 2,500 years ago.',
    ),
    QuizQuestion(
      question: 'Which symbol was stamped on ancient Pandya copper coins?',
      options: [
        'Twin fish',
        'Sun chariot',
        'White elephant',
        'Lotus flower',
      ],
      correctIndex: 0,
      explanation:
          'The twin fish was the royal emblem of the Pandya dynasty and appeared on their Sangam-era coins.',
    ),
    QuizQuestion(
      question: 'What makes the Shore Temple at Mahabalipuram special?',
      options: [
        'It is made of white marble',
        'It is one of the oldest stone temples in South India',
        'It is built inside a cave',
        'It has 24 chariot wheels',
      ],
      correctIndex: 1,
      explanation:
          'Built by the Pallavas in the 8th century beside the Bay of Bengal, the Shore Temple is one of South India’s oldest stone temples.',
    ),
    QuizQuestion(
      question: 'What are Athangudi tiles from Chettinad traditionally made over?',
      options: [
        'Wooden planks',
        'Iron sheets',
        'Glass plates',
        'Clay bricks',
      ],
      correctIndex: 2,
      explanation:
          'Athangudi tiles are handmade by pouring sand, cement, and natural colors onto glass plates.',
    ),
    QuizQuestion(
      question: 'Which monument in Odisha is shaped like a giant stone chariot with 24 wheels?',
      options: [
        'Taj Mahal',
        'Sun Temple Konark',
        'Dilwara Jain Temples',
        'Iron Pillar of Delhi',
      ],
      correctIndex: 1,
      explanation:
          'The Sun Temple at Konark was built in the 13th century as a giant chariot dedicated to the Sun God Surya.',
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;
  bool _showResults = false;

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      setState(() {
        _showResults = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _answered = false;
      _showResults = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Heritage Quiz',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colorScheme.onSurface,
      ),
      body: _showResults
          ? _buildResultsView(colorScheme)
          : _buildQuestionView(colorScheme),
    );
  }

  Widget _buildQuestionView(ColorScheme colorScheme) {
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress and live score
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Score: $_score',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 24),
          // Question card
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    question.question,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Answer options
                  ...List.generate(question.options.length, (index) {
                    return _buildOptionTile(
                      colorScheme: colorScheme,
                      option: question.options[index],
                      index: index,
                      correctIndex: question.correctIndex,
                    );
                  }),
                  if (_answered) ...[
                    const SizedBox(height: 16),
                    _buildExplanationBox(colorScheme, question),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _answered ? _nextQuestion : null,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              _currentIndex < _questions.length - 1
                  ? 'Next Question'
                  : 'View Results',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required ColorScheme colorScheme,
    required String option,
    required int index,
    required int correctIndex,
  }) {
    final isSelected = _selectedOption == index;
    final isCorrect = index == correctIndex;

    Color borderColor = colorScheme.outlineVariant;
    Color backgroundColor = colorScheme.surface;
    IconData? trailingIcon;
    Color? iconColor;

    if (_answered) {
      if (isCorrect) {
        borderColor = Colors.green;
        backgroundColor = Colors.green.withValues(alpha: 0.12);
        trailingIcon = Icons.check_circle;
        iconColor = Colors.green;
      } else if (isSelected) {
        borderColor = Colors.red;
        backgroundColor = Colors.red.withValues(alpha: 0.12);
        trailingIcon = Icons.cancel;
        iconColor = Colors.red;
      }
    } else if (isSelected) {
      borderColor = colorScheme.primary;
      backgroundColor = colorScheme.primary.withValues(alpha: 0.08);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _selectOption(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected || (_answered && isCorrect)
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, color: iconColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExplanationBox(ColorScheme colorScheme, QuizQuestion question) {
    final isCorrect = _selectedOption == question.correctIndex;
    final accentColor = isCorrect ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isCorrect ? 'Correct!' : 'Not quite right',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: accentColor,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            question.explanation,
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onSurface,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsView(ColorScheme colorScheme) {
    final total = _questions.length;
    final percentage = ((_score / total) * 100).round();

    String message;
    IconData icon;
    if (percentage >= 80) {
      message = 'Excellent work! You know your heritage well.';
      icon = Icons.emoji_events;
    } else if (percentage >= 50) {
      message = 'Good job! Keep exploring to learn even more.';
      icon = Icons.thumb_up;
    } else {
      message = 'Nice try! Review the heritage collections and try again.';
      icon = Icons.school;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72, color: colorScheme.primary),
            const SizedBox(height: 16),
            const Text(
              'Quiz Complete!',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              '$_score / $total ($percentage%)',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.replay),
                label: const Text('Retake Quiz'),
                onPressed: _restartQuiz,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).maybePop(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
