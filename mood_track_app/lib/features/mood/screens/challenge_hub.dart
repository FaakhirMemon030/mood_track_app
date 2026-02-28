import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/theme/app_theme.dart';
import '../models/mood_entry.dart';
import '../../challenges/widgets/breathing_bubble.dart';
import '../../games/screens/bubble_pop_game.dart';
import '../../challenges/widgets/joke_widget.dart';
import '../../challenges/widgets/quiz_widget.dart';

class ChallengeHub extends StatefulWidget {
  const ChallengeHub({super.key});

  @override
  State<ChallengeHub> createState() => _ChallengeHubState();
}

class _ChallengeHubState extends State<ChallengeHub> {
  int _currentStep = 0; // 0: Joke, 1: Quiz, 2: Game/Special Mission

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final mood = args['mood'] as MoodType;
    final logId = args['logId'] as String;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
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
                const SizedBox(height: 20),
                _buildProgressDots(),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: _buildChallengeContent(context, mood, logId),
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

  Widget _buildProgressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 40,
          height: 8,
          decoration: BoxDecoration(
            color: index <= _currentStep ? AppTheme.secondaryColor : Colors.white10,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildHeader(MoodType mood) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          FadeInDown(
            child: Text(
              'Mission: ${mood.name.toUpperCase()}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getStepTitle(),
            style: const TextStyle(color: AppTheme.secondaryColor, fontSize: 16),
          ),
        ],
      ),
    );
  }

  String _getStepTitle() {
    switch (_currentStep) {
      case 0: return "STEP 1: REVEAL";
      case 1: return "STEP 2: ENLIGHTEN";
      case 2: return "STEP 3: CONQUER";
      default: return "";
    }
  }

  Widget _buildChallengeContent(BuildContext context, MoodType mood, String logId) {
    if (_currentStep == 0) {
      return JokeWidget(mood: mood, onComplete: _nextStep);
    }
    if (_currentStep == 1) {
      return QuizWidget(mood: mood, onComplete: _nextStep);
    }

    // Step 2: Final Special Mission
    switch (mood) {
      case MoodType.sad:
        return _buildSmileMission(context, logId);
      case MoodType.angry:
        return _buildAngryMission(context, logId);
      case MoodType.anxious:
        return _buildAnxiousMission(context, logId);
      case MoodType.happy:
        return _buildHappyMission(context, logId);
      case MoodType.neutral:
        return _buildNeutralMission(context, logId);
      case MoodType.excited:
        return _buildExcitedMission(context, logId);
      case MoodType.tired:
        return _buildTiredMission(context, logId);
      default:
        return _buildGeneralMission(context, logId);
    }
  }

  void _nextStep() {
    setState(() => _currentStep++);
  }

  // Activity UI (Step 2 final)
  Widget _buildNeutralMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.balance, size: 80, color: Colors.grey),
            const SizedBox(height: 24),
            const Text(
              'Final Mission: ZEN',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Clear your mind and find 3 things in the room that are perfectly still.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Zen Sequence'),
              child: const Text('I AM CENTERED'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExcitedMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.star, size: 80, color: Colors.purpleAccent),
            const SizedBox(height: 24),
            const Text(
              'Final Mission: STAR CATCHER',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Jump as high as you can 5 times and imagine you are catching stars!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Stellar Sequence'),
              child: const Text('STARS CAUGHT!'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTiredMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.cloud, size: 80, color: Colors.white54),
            const SizedBox(height: 24),
            const Text(
              'Final Mission: CLOUD DRIFT',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Close your eyes for 30 seconds and imagine you are floating on a soft cloud.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Cloud Sequence'),
              child: const Text('I FEEL RESTED'),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSmileMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.face_retouching_natural, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 24),
            const Text(
              'Final Mission: SMILE',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Record a funny video of yourself or find a meme that makes you laugh out loud!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Smile Sequence'),
              child: const Text('I AM SMILING!'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAngryMission(BuildContext context, String logId) {
    return FadeInUp(
      child: Column(
        children: [
          const Text(
            'Pop the Angry Bubbles!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BubblePopGame(logId: logId)),
              );
            },
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.redAccent.withOpacity(0.3),
                border: Border.all(color: Colors.redAccent, width: 2),
                boxShadow: [BoxShadow(color: Colors.redAccent.withOpacity(0.2), blurRadius: 20)],
              ),
              child: const Icon(Icons.flash_on, size: 64, color: Colors.white),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Tap to start the blast!', style: TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }

  Widget _buildAnxiousMission(BuildContext context, String logId) {
    return FadeInUp(
      child: Column(
        children: [
          const BreathingBubble(),
          const SizedBox(height: 48),
          ElevatedButton(
            onPressed: () => _completeActivity(context, logId, 'Calm Sequence'),
            child: const Text('I FEEL BETTER'),
          ),
        ],
      ),
    );
  }

  Widget _buildHappyMission(BuildContext context, String logId) {
    return FadeInUp(
      child: GlassContainer(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.send_rounded, size: 80, color: Colors.yellowAccent),
            const SizedBox(height: 24),
            const Text(
              'Spread the Joy',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Send a "You are awesome!" message to someone you love right now.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _completeActivity(context, logId, 'Joy Sequence'),
              child: const Text('MISSION DONE'),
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
  final EdgeInsetsGeometry? padding;

  const GlassContainer({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: child,
    );
  }
}

