import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../mood/models/mood_entry.dart';
import '../../../core/theme/app_theme.dart';

class JokeWidget extends StatelessWidget {
  final MoodType mood;
  final VoidCallback onComplete;

  const JokeWidget({super.key, required this.mood, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    String joke = _getJokeForMood(mood);
    String title = "Funny Mission";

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
            const Icon(Icons.emoji_emotions_outlined, size: 64, color: AppTheme.accentColor),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              joke,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: onComplete,
              child: const Text('READY FOR NEXT?'),
            ),
          ],
        ),
      ),
    );
  }

  String _getJokeForMood(MoodType mood) {
    switch (mood) {
      case MoodType.sad:
        return 'Call a friend and say "Meow" then hang up! Or just smile at a stranger (virtually).';
      case MoodType.angry:
        return 'Try to lick your elbow for 30 seconds. If you fail, you must say "I am a happy unicorn" 5 times!';
      case MoodType.anxious:
        return 'Name 5 things you can see that are blue. Now find 3 things that are fuzzy. Focus on the fuzzy!';
      case MoodType.happy:
        return 'Tell a joke to the nearest mirror and laugh like you just heard the funniest thing ever!';
      case MoodType.neutral:
        return 'Try to balance on one foot for 45 seconds while humming your favorite song. Don\'t wobble!';
      case MoodType.excited:
        return 'Do your best "Victory Dance" for 20 seconds. If nobody is watching, do it twice as hard!';
      case MoodType.tired:
        return 'Wiggle your shoulders for 10 seconds, then take the deepest breath you\'ve taken all day.';
      default:
        return 'Smile at the screen for 10 seconds. You look great today!';
    }
  }
}
