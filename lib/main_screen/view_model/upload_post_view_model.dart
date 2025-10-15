import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_final_project/main_screen/repos/mood_post_repo.dart';
import 'package:flutter_final_project/models/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class UploadPostViewModel extends AsyncNotifier<void> {
  late final MoodPostRepo _moodPostRepo;

  @override
  FutureOr<void> build() {
    _moodPostRepo = ref.read(moodPostRepo);
  }

  Future<void> uploadPost(BuildContext context, PostModel mood) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _moodPostRepo.saveMood(mood);
      context.go("/home");
    });
  }
}

final uploadPostProvider = AsyncNotifierProvider<UploadPostViewModel, void>(
  () => UploadPostViewModel(),
);
