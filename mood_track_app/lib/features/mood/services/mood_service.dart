import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/mood_entry.dart';

final moodServiceProvider = Provider<MoodService>((ref) => MoodService());

class MoodService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> saveMoodBefore(String userId, MoodType mood) async {
    final docRef = await _firestore.collection('mood_logs').add({
      'userId': userId,
      'moodBefore': mood.name,
      'timestamp': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  Future<void> updateMoodAfter(String logId, MoodType mood, String activity) async {
    await _firestore.collection('mood_logs').doc(logId).update({
      'moodAfter': mood.name,
      'activityCompleted': activity,
    });
  }

  Stream<List<MoodEntry>> getUserMoodHistory(String userId) {
    return _firestore
        .collection('mood_logs')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MoodEntry.fromMap(doc.id, doc.data()))
            .toList());
  }

  Stream<List<MoodEntry>> getAllMoodHistory() {
    return _firestore
        .collection('mood_logs')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MoodEntry.fromMap(doc.id, doc.data()))
            .toList());
  }
}
