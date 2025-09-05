import 'package:flutter/material.dart';

import '../presentation/3d_interaction_screen/3d_interaction_screen.dart';
import '../presentation/camera_capture_screen/camera_capture_screen.dart';
import '../presentation/history_gallery_screen/history_gallery_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/onboarding_screen/onboarding_screen.dart';
import '../presentation/permission_request_screen/permission_request_screen.dart';
import '../presentation/processing_screen/processing_screen.dart';
import '../presentation/results_screen/results_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String historyGalleryScreen = '/history-gallery-screen';
  static const String resultsScreen = '/results-screen';
  static const String cameraCaptureScreen = '/camera-capture-screen';
  static const String homeScreen = '/home-screen';
  static const String threeDInteractionScreen = '/3d-interaction-screen';
  static const String settingsScreen = '/settings-screen';
  static const String onboardingScreen = '/onboarding-screen';
  static const String permissionRequestScreen = '/permission-request-screen';
  static const String processingScreen = '/processing-screen';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case initial:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case historyGalleryScreen:
        return MaterialPageRoute(builder: (_) => HistoryGalleryScreen());
      case cameraCaptureScreen:
        return MaterialPageRoute(builder: (_) => CameraCaptureScreen());
      case onboardingScreen:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());
      case processingScreen:
        return MaterialPageRoute(builder: (_) => ProcessingScreen());
      case homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case threeDInteractionScreen:
        return MaterialPageRoute(builder: (_) => ThreeDInteractionScreen());
      case settingsScreen:
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      case permissionRequestScreen:
        return MaterialPageRoute(builder: (_) => PermissionRequestScreen());
      case resultsScreen:
        return MaterialPageRoute(builder: (_) => ResultsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route not found: ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}
