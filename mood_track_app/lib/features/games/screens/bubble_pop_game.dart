import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../mood/services/mood_service.dart';

class BubblePopGame extends ConsumerStatefulWidget {
  final String logId;
  const BubblePopGame({super.key, required this.logId});

  @override
  ConsumerState<BubblePopGame> createState() => _BubblePopGameState();
}

class _BubblePopGameState extends ConsumerState<BubblePopGame> {
  int _score = 0;
  final List<Offset> _bubbles = [];
  final Random _random = Random();
  late Size _screenSize;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _screenSize = MediaQuery.of(context).size;
      _spawnBubble();
    });
  }

  void _spawnBubble() {
    if (!mounted) return;
    setState(() {
      _bubbles.add(Offset(
        _random.nextDouble() * (_screenSize.width - 100) + 50,
        _random.nextDouble() * (_screenSize.height - 200) + 100,
      ));
    });
    if (_score < 15) {
      Future.delayed(const Duration(milliseconds: 800), _spawnBubble);
    }
  }

  void _popBubble(int index) {
    HapticFeedback.heavyImpact();
    setState(() {
      _bubbles.removeAt(index);
      _score++;
    });
    if (_score >= 15) {
      _finishGame();
    }
  }

  void _finishGame() {
    Navigator.pushReplacementNamed(
      context,
      '/feedback',
      arguments: {'logId': widget.logId, 'activity': 'Bubble Pop Game'},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      body: Stack(
        children: [
          // Score
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Score: $_score / 15',
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          // Bubbles
          ..._bubbles.asMap().entries.map((entry) {
            return Positioned(
              left: entry.value.dx - 40,
              top: entry.value.dy - 40,
              child: GestureDetector(
                onTap: () => _popBubble(entry.key),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Colors.redAccent.withOpacity(0.4), Colors.redAccent.withOpacity(0.8)],
                    ),
                    border: Border.all(color: Colors.white38),
                    boxShadow: [
                      BoxShadow(color: Colors.redAccent.withOpacity(0.3), blurRadius: 10),
                    ],
                  ),
                  child: const Center(child: Icon(Icons.flash_on, color: Colors.white)),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
