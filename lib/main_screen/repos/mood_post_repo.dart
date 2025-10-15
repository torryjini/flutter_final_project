import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_final_project/models/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MoodPostRepo {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveMood(PostModel post) async {
    await _db.collection("mood_post").add(post.toJson());
  }
}

final moodPostRepo = Provider((ref) => MoodPostRepo());
