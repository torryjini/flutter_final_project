import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_final_project/constant/sizes.dart';
import 'package:flutter_final_project/firebase_options.dart';
import 'package:flutter_final_project/router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    const ProviderScope(
      child: MoodTracker(),
    ),
  );
}

class MoodTracker extends ConsumerWidget {
  const MoodTracker({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(routerProvider),
      title: 'MOOD',
      theme: ThemeData(
        primaryColor: const Color(0xffffa6f6),
        cardColor: const Color(0xff74bda9),
        textTheme: const TextTheme(
          titleMedium: TextStyle(
            color: Colors.black,
            fontSize: Sizes.size20,
            fontWeight: FontWeight.w900,
          ),
          labelMedium: TextStyle(
            color: Colors.black,
            fontSize: Sizes.size18,
            fontWeight: FontWeight.w500,
          ),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xffece6c2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xffece6c2),
          centerTitle: true,
        ),
        bottomAppBarTheme: const BottomAppBarTheme(
          color: Color(0xffece6c2),
        ),
      ),
    );
  }
}
