import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

enum MoodType { angry, sad, happy, neutral, anxious, excited, tired }

class MoodEntry {
  final String id;
  final String userId;
  final MoodType moodBefore;
  final MoodType? moodAfter;
  final DateTime timestamp;
  final String? activityCompleted;

  MoodEntry({
    required this.id,
    required this.userId,
    required this.moodBefore,
    this.moodAfter,
    required this.timestamp,
    this.activityCompleted,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'moodBefore': moodBefore.name,
      'moodAfter': moodAfter?.name,
      'timestamp': timestamp,
      'activityCompleted': activityCompleted,
    };
  }

  factory MoodEntry.fromMap(String id, Map<String, dynamic> map) {
    return MoodEntry(
      id: id,
      userId: map['userId'],
      moodBefore: MoodType.values.byName(map['moodBefore']),
      moodAfter: map['moodAfter'] != null ? MoodType.values.byName(map['moodAfter']) : null,
      timestamp: (map['timestamp'] as Timestamp).toDate(),
      activityCompleted: map['activityCompleted'],
    );
  }
}

class MoodData {
  final String label;
  final IconData icon;
  final Color color;
  final MoodType type;

  MoodData({
    required this.label,
    required this.icon,
    required this.color,
    required this.type,
  });
}

final List<MoodData> moodsList = [
  MoodData(label: 'Angry', icon: Icons.sentiment_very_dissatisfied, color: Colors.redAccent, type: MoodType.angry),
  MoodData(label: 'Sad', icon: Icons.sentiment_dissatisfied, color: Colors.blueAccent, type: MoodType.sad),
  MoodData(label: 'Happy', icon: Icons.sentiment_very_satisfied, color: Colors.yellowAccent, type: MoodType.happy),
  MoodData(label: 'Neutral', icon: Icons.sentiment_neutral, color: Colors.grey, type: MoodType.neutral),
  MoodData(label: 'Anxious', icon: Icons.query_builder, color: Colors.orangeAccent, type: MoodType.anxious),
  MoodData(label: 'Excited', icon: Icons.bolt, color: Colors.purpleAccent, type: MoodType.excited),
  MoodData(label: 'Tired', icon: Icons.bedtime, color: Colors.brown, type: MoodType.tired),
];
