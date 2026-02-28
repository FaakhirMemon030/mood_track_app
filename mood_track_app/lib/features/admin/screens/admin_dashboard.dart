import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../mood/services/mood_service.dart';
import '../../mood/models/mood_entry.dart';
import '../../../core/theme/app_theme.dart';

class AdminDashboard extends ConsumerWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Admin Universe'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<List<MoodEntry>>(
        // Admin sees EVERYTHING - we'll need a special method in MoodService or use a global query
        stream: ref.watch(moodServiceProvider).getAllMoodHistory(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No user data available yet.', style: TextStyle(color: Colors.white70)));
          }

          final entries = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final moodB = moodsList.firstWhere((m) => m.type == entry.moodBefore);
              final moodA = entry.moodAfter != null 
                  ? moodsList.firstWhere((m) => m.type == entry.moodAfter) 
                  : null;

              return Card(
                color: Colors.white.withOpacity(0.05),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  title: Text('User ID: ${entry.userId.substring(0, 8)}...', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Activity: ${entry.activityCompleted ?? "None"}', style: const TextStyle(color: Colors.cyanAccent)),
                      Text('Time: ${entry.timestamp.toString().substring(0, 16)}', style: const TextStyle(color: Colors.white38)),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(moodB.icon, color: moodB.color, size: 24),
                      const Icon(Icons.arrow_forward, color: Colors.white24, size: 16),
                      if (moodA != null) Icon(moodA.icon, color: moodA.color, size: 24) else const Icon(Icons.help_outline, color: Colors.white24),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
