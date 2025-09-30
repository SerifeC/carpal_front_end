import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/main_menu_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/phalen_test_screen.dart';
import '../screens/motion_prep_screen.dart';
import '../screens/motion_record_screen.dart';
import '../screens/results_screen.dart';
import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/about_screen.dart';
import '../screens/index_prep_screen.dart';
import '../screens/profile_desc_screen.dart';
import '../screens/mid_prep_screen.dart';
import '../screens/ring_prep_screen.dart';
import '../screens/pinky_prep_screen.dart';
import '../screens/izah_prep_screen.dart';
import '../screens/izah_record_screen.dart';
import '../screens/index_record_screen.dart';
import '../screens/ring_record_screen.dart';
import '../screens/pinky_record_screen.dart';
import '../screens/mid_record_screen.dart';
import '../screens/hand_region_selection_screen.dart';
import '../screens/phalen_test_1_prep_screen.dart';
import '../screens/phalen_test_1_screen.dart';
import '../screens/hand_region_selection_new_screen.dart';
import '../screens/phalen_test_2_prep_screen.dart';
import '../screens/phalen_test_2_screen.dart';
import '../screens/movement_instruction_screen.dart';
import '../screens/results_new_screen.dart';
import '../screens/numbness_selection_screen.dart';
import '../screens/parestezia_selection_screen.dart';
import '../screens/pain_selection_screen.dart';
import '../services/auth_service.dart';

class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Authentication Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main App Routes
      GoRoute(
        path: '/main-menu',
        name: 'main-menu',
        builder: (context, state) => const MainMenuScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/profile-desc',
        name: 'profile-desc',
        builder: (context, state) => const ProfileDescScreen(),
      ),
      
      // Test Routes
      GoRoute(
        path: '/phalen-test',
        name: 'phalen-test',
        builder: (context, state) => const PhalenTestScreen(),
      ),
      GoRoute(
        path: '/motion-prep',
        name: 'motion-prep',
        builder: (context, state) => const MotionPrepScreen(),
      ),
      GoRoute(
        path: '/motion-record',
        name: 'motion-record',
        builder: (context, state) => const MotionRecordScreen(),
      ),
      
                  // Index Test Routes
                  GoRoute(
                    path: '/index-prep',
                    name: 'index-prep',
                    builder: (context, state) => const IndexPrepScreen(),
                  ),
                  
                  // Mid Test Routes
                  GoRoute(
                    path: '/mid-prep',
                    name: 'mid-prep',
                    builder: (context, state) => const MidPrepScreen(),
                  ),
                  
                  // Ring Test Routes
                  GoRoute(
                    path: '/ring-prep',
                    name: 'ring-prep',
                    builder: (context, state) => const RingPrepScreen(),
                  ),
                  
                  // Pinky Test Routes
                  GoRoute(
                    path: '/pinky-prep',
                    name: 'pinky-prep',
                    builder: (context, state) => const PinkyPrepScreen(),
                  ),
      
                  // İzah Test Routes
                  GoRoute(
                    path: '/izah-prep',
                    name: 'izah-prep',
                    builder: (context, state) => const IzahPrepScreen(),
                  ),
                  GoRoute(
                    path: '/izah-record',
                    name: 'izah-record',
                    builder: (context, state) => const IzahRecordScreen(),
                  ),
                  
                  // Index Test Routes
                  GoRoute(
                    path: '/index-record',
                    name: 'index-record',
                    builder: (context, state) => const IndexRecordScreen(),
                  ),
                  
                  // Middle Test Routes
                  GoRoute(
                    path: '/mid-record',
                    name: 'mid-record',
                    builder: (context, state) => const MidRecordScreen(),
                  ),
                  
                  // Ring Test Routes
                  GoRoute(
                    path: '/ring-record',
                    name: 'ring-record',
                    builder: (context, state) => const RingRecordScreen(),
                  ),
                  
                  // Pinky Test Routes
                  GoRoute(
                    path: '/pinky-record',
                    name: 'pinky-record',
                    builder: (context, state) => const PinkyRecordScreen(),
                  ),
      
      // Hand Region Selection
      GoRoute(
        path: '/hand-region-selection',
        name: 'hand-region-selection',
        builder: (context, state) => const HandRegionSelectionScreen(),
      ),
      
      // New Test Flow
      GoRoute(
        path: '/phalen-test-1-prep',
        name: 'phalen-test-1-prep',
        builder: (context, state) => const PhalenTest1PrepScreen(),
      ),
      GoRoute(
        path: '/phalen-test-1',
        name: 'phalen-test-1',
        builder: (context, state) => const PhalenTest1Screen(),
      ),
      GoRoute(
        path: '/hand-region-selection-new',
        name: 'hand-region-selection-new',
        builder: (context, state) => const HandRegionSelectionNewScreen(),
      ),
      GoRoute(
        path: '/phalen-test-2-prep',
        name: 'phalen-test-2-prep',
        builder: (context, state) => const PhalenTest2PrepScreen(),
      ),
      GoRoute(
        path: '/phalen-test-2',
        name: 'phalen-test-2',
        builder: (context, state) => const PhalenTest2Screen(),
      ),
      GoRoute(
        path: '/movement-instruction',
        name: 'movement-instruction',
        builder: (context, state) => const MovementInstructionScreen(),
      ),
      GoRoute(
        path: '/results-new',
        name: 'results-new',
        builder: (context, state) => const ResultsNewScreen(),
      ),
      
      // Hand Region Selection Routes
      GoRoute(
        path: '/numbness-selection',
        name: 'numbness-selection',
        builder: (context, state) => const NumbnessSelectionScreen(),
      ),
      GoRoute(
        path: '/parestezia-selection',
        name: 'parestezia-selection',
        builder: (context, state) => const ParesteziaSelectionScreen(),
      ),
      GoRoute(
        path: '/pain-selection',
        name: 'pain-selection',
        builder: (context, state) => const PainSelectionScreen(),
      ),
      
      // Results and History
      GoRoute(
        path: '/results',
        name: 'results',
        builder: (context, state) => const ResultsScreen(),
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const HistoryScreen(),
      ),
      
      // Settings and About
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),
    ],
    redirect: (context, state) {
      final authService = Provider.of<AuthService>(context, listen: false);
      final isLoggedIn = authService.currentUser != null;
      final isAuthRoute = state.matchedLocation == '/login' || 
                         state.matchedLocation == '/register' ||
                         state.matchedLocation == '/splash';
      
      // Eğer kullanıcı giriş yapmamışsa ve auth route'da değilse login'e yönlendir
      if (!isLoggedIn && !isAuthRoute) {
        return '/login';
      }
      
      // Eğer kullanıcı giriş yapmışsa ve auth route'daysa ana menüye yönlendir
      if (isLoggedIn && isAuthRoute && state.matchedLocation != '/splash') {
        return '/main-menu';
      }
      
      return null; // Yönlendirme yapma
    },
  );

  static GoRouter get router => _router;
}
