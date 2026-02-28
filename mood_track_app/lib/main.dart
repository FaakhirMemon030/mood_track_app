import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/signup_screen.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'features/mood/screens/mood_selection_screen.dart';
import 'features/mood/screens/challenge_hub.dart';
import 'features/stats/screens/feedback_screen.dart';
import 'features/stats/screens/mood_stats_screen.dart';
import 'features/auth/services/auth_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('Firebase initialized successfully');
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
  
  runApp(
    const ProviderScope(
      child: MoodVerseApp(),
    ),
  );
}

class MoodVerseApp extends ConsumerWidget {
  const MoodVerseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'MoodVerse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
import 'features/admin/screens/admin_dashboard.dart';

// ... (inside main.dart)

      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const AuthWrapper(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const MoodSelectionScreen(),
        '/challenge_hub': (context) => const ChallengeHub(),
        '/feedback': (context) => const FeedbackScreen(),
        '/stats': (context) => const MoodStatsScreen(),
        '/admin': (context) => const AdminDashboard(),
      },
    );
  }
}

class AuthWrapper extends ConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authServiceProvider).authStateChanges;

    return StreamBuilder(
      stream: authState,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData) {
          return const MoodSelectionScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
