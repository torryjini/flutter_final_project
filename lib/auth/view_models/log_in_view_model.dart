import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_final_project/auth/repos/auth_repo.dart';
import 'package:flutter_final_project/utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LogInViewModel extends AsyncNotifier<void> {
  late final AuthRepo _authRepo;

  @override
  FutureOr<void> build() {
    _authRepo = ref.read(authRepo);
  }

  Future<void> logIn(
      String email, String password, BuildContext context) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () async => _authRepo.signIn(email, password),
    );
    if (state.hasError) {
      showFirebaseErrorSnack(context, state.error);
    } else {
      context.go("/home");
    }
  }
}

final logInProvider = AsyncNotifierProvider<LogInViewModel, void>(
  () => LogInViewModel(),
);
