import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../mood/models/mood_entry.dart';
import '../../../core/theme/app_theme.dart';

class QuizWidget extends StatefulWidget {
  final MoodType mood;
  final VoidCallback onComplete;

  const QuizWidget({super.key, required this.mood, required this.onComplete});

  @override
  State<QuizWidget> createState() => _QuizWidgetState();
}

class _QuizWidgetState extends State<QuizWidget> {
  int _currentQuestionIndex = 0;
  bool _answered = false;

  final Map<MoodType, List<QuizQuestion>> _questions = {
    MoodType.sad: [
      QuizQuestion(
          question: "Which animal is known to hold hands while sleeping?",
          options: ["Otters", "Monkeys", "Pandas", "Cats"],
          correctIndex: 0)
    ],
    MoodType.angry: [
      QuizQuestion(
          question: "How long can a snail sleep?",
          options: ["3 Hours", "3 Days", "3 Weeks", "3 Years"],
          correctIndex: 3)
    ],
    MoodType.anxious: [
      QuizQuestion(
          question: "What fruit has seeds on the outside?",
          options: ["Apple", "Banana", "Strawberry", "Mango"],
          correctIndex: 2)
    ],
    MoodType.happy: [
      QuizQuestion(
          question: "What is the only state whose name can be typed on one row of a QWERTY keyboard?",
          options: ["Alaska", "Texas", "Utah", "Ohio"],
          correctIndex: 0)
    ],
    MoodType.neutral: [
      QuizQuestion(
          question: "Which country has the most natural lakes?",
          options: ["USA", "Canada", "Russia", "Brazil"],
          correctIndex: 1)
    ],
    MoodType.excited: [
      QuizQuestion(
          question: "How fast can a sneeze travel?",
          options: ["10 mph", "50 mph", "100 mph", "500 mph"],
          correctIndex: 2)
    ],
    MoodType.tired: [
      QuizQuestion(
          question: "What animal sleeping pattern is called 'unihemispheric'?",
          options: ["Dolphins", "Lions", "Sloths", "Horses"],
          correctIndex: 0)
    ],
  };

  @override
  Widget build(BuildContext context) {
    final moodQuestions = _questions[widget.mood] ?? _questions[MoodType.sad]!;
    final currentQ = moodQuestions[_currentQuestionIndex];

    return FadeInUp(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Quick Quiz", style: TextStyle(color: Colors.white38, fontSize: 14)),
            const SizedBox(height: 12),
            Text(
              currentQ.question,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 24),
            ...currentQ.options.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: _answered ? null : () => _onAnswer(entry.key),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: _answered && entry.key == currentQ.correctIndex ? Colors.green : Colors.white24),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: Text(entry.value, style: const TextStyle(color: Colors.white)),
                  ),
                ),
              );
            }),
            if (_answered)
              FadeIn(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: ElevatedButton(
                    onPressed: widget.onComplete,
                    child: const Text('GREAT! CONTINUING...'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _onAnswer(int index) {
    setState(() => _answered = true);
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  QuizQuestion({required this.question, required this.options, required this.correctIndex});
}
