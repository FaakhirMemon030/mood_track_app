import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/theme/app_theme.dart';
import '../models/mood_entry.dart';
import '../../challenges/widgets/breathing_bubble.dart';
import '../../games/screens/bubble_pop_game.dart';

class ChallengeHub extends StatelessWidget {
  const ChallengeHub({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final mood = args['mood'] as MoodType;
    final logId = args['logId'] as String;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(mood),
                Expanded(
                  child: _buildChallengeContent(context, mood, logId),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(MoodType mood) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          FadeInDown(
            child: Text(
              'Your ${mood.name.toUpperCase()} Mission',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 8),
          FadeInDown(
            delay: const Duration(milliseconds: 200),
            child: const Text(
              'Complete this mission to feel better!',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeContent(BuildContext context, MoodType mood, String logId) {
    switch (mood) {
      case MoodType.sad:
        return _buildSmileMission(context, logId);
      case MoodType.angry:
        return _buildAngryMission(context, logId);
      case MoodType.anxious:
        return _buildAnxiousMission(context, logId);
      case MoodType.happy:
        return _buildHappyMission(context, logId);
      default:
        return _buildGeneralMission(context, logId);
    }
  }

  Widget _buildSmileMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.face_retouching_natural, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 24),
            const Text(
              'The Smile Mission',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Record a 5-second video of yourself making a monkey face or call a friend and just say "Meow"!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Smile Mission'),
              child: const Text('I DID IT!'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAngryMission(BuildContext context, String logId) {
    return FadeInUp(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Bubble Pop Blast',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'Pop as many bubbles as you can to release the tension!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BubblePopGame(logId: logId),
                ),
              );
            },
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.redAccent.withOpacity(0.3),
                border: Border.all(color: Colors.redAccent, width: 2),
              ),
              child: const Icon(Icons.pest_control_rodent, size: 80, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnxiousMission(BuildContext context, String logId) {
    return FadeInUp(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BreathingBubble(),
          const SizedBox(height: 48),
          const Text(
            'Follow the bubble...',
            style: TextStyle(fontSize: 20, color: Colors.white70),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => _completeActivity(context, logId, 'Breathing Exercise'),
            child: const Text('I FEEL CALMER'),
          ),
        ],
      ),
    );
  }

  Widget _buildHappyMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.send_rounded, size: 80, color: Colors.yellowAccent),
            const SizedBox(height: 24),
            const Text(
              'Spread the Joy',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Tell a funny joke to someone nearby or send a hilarious meme to a friend right now!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Spread Joy'),
              child: const Text('MISSION ACCOMPLISHED'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneralMission(BuildContext context, String logId) {
    return _buildHappyMission(context, logId);
  }

  void _completeActivity(BuildContext context, String logId, String activity) {
    Navigator.pushReplacementNamed(
      context,
      '/feedback',
      arguments: {'logId': logId, 'activity': activity},
    );
  }
}

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const GlassContainer({super.key, required this.child, this.margin, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white24),
      ),
      child: child,
    );
  }
}
