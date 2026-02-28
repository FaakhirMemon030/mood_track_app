
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:animate_do/animate_do.dart';
import '../../auth/services/auth_service.dart';
import '../../mood/services/mood_service.dart';
import '../../mood/models/mood_entry.dart';

class MoodStatsScreen extends ConsumerWidget {
  const MoodStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authServiceProvider).currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29),
      appBar: AppBar(
        title: const Text('Mood Progress'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: user == null
          ? const Center(child: Text('Please login to see stats'))
          : StreamBuilder<List<MoodEntry>>(
              stream: ref.watch(moodServiceProvider).getUserMoodHistory(user.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No mood history yet.', style: TextStyle(color: Colors.white70)));
                }

                final entries = snapshot.data!;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FadeInDown(
                        child: const Text(
                          'Your Mood Journey',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 32),
                      FadeInUp(
                        child: _buildComparisonCard(entries.first),
                      ),
                      const SizedBox(height: 48),
                      FadeInUp(
                        delay: const Duration(milliseconds: 200),
                        child: const Text(
                          'Weekly Trends',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 250,
                        child: _buildMoodChart(entries),
                      ),
                      const SizedBox(height: 48),
                      Center(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                          child: const Text('BACK TO HOME'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildComparisonCard(MoodEntry entry) {
    final moodBefore = moodsList.firstWhere((m) => m.type == entry.moodBefore);
    final moodAfter = entry.moodAfter != null ? moodsList.firstWhere((m) => m.type == entry.moodAfter) : null;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          const Text('Latest Mission Result', style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMoodIndicator('Before', moodBefore),
              const Icon(Icons.arrow_forward, color: Colors.white24, size: 30),
              if (moodAfter != null) _buildMoodIndicator('After', moodAfter) else const Text('Pending...', style: TextStyle(color: Colors.white24)),
            ],
          ),
          if (entry.activityCompleted != null) ...[
            const SizedBox(height: 24),
            Text('Activity: ${entry.activityCompleted}', style: const TextStyle(color: Colors.cyanAccent)),
          ]
        ],
      ),
    );
  }

  Widget _buildMoodIndicator(String label, MoodData mood) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38)),
        const SizedBox(height: 12),
        Icon(mood.icon, color: mood.color, size: 40),
        const SizedBox(height: 8),
        Text(mood.label, style: TextStyle(color: mood.color, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildMoodChart(List<MoodEntry> entries) {
    final limitedEntries = entries.take(7).toList().reversed.toList();
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: limitedEntries.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.moodBefore.index.toDouble());
            }).toList(),
            isCurved: true,
            color: Colors.cyanAccent,
            barWidth: 4,
            belowBarData: BarAreaData(
              show: true,
              color: Colors.cyanAccent.withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }
}
