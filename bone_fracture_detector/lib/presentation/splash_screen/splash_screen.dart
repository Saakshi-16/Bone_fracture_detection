import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../theme/app_theme.dart';
import './widgets/animated_logo_widget.dart';
import './widgets/loading_progress_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeInAnimation;
  late Animation<double> _scaleAnimation;
  double _loadingProgress = 0.0;
  bool _isFirstTimeUser = false;
  final int _splashDuration = 3500; // milliseconds

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _simulateLoading();
    _checkFirstTimeUser();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeInAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
  }

  void _simulateLoading() {
    const loadingInterval = Duration(milliseconds: 100);
    Timer.periodic(loadingInterval, (timer) {
      if (_loadingProgress < 1.0) {
        setState(() {
          // Simulate different loading speeds for different components
          double increment = 0.02;

          // Slow down at certain points to simulate loading different components
          if (_loadingProgress > 0.7 && _loadingProgress < 0.8) {
            increment = 0.01; // ML model loading (slower)
          } else if (_loadingProgress > 0.4 && _loadingProgress < 0.5) {
            increment = 0.015; // 3D reconstruction components (medium)
          }

          _loadingProgress += increment;
          if (_loadingProgress > 1.0) _loadingProgress = 1.0;
        });
      } else {
        timer.cancel();
        _navigateToNextScreen();
      }
    });

    // Ensure navigation happens even if loading simulation completes early
    Future.delayed(Duration(milliseconds: _splashDuration), () {
      _navigateToNextScreen();
    });
  }

  void _checkFirstTimeUser() async {
    // This would typically check shared preferences or other local storage
    // For this example, we'll simulate a first-time user
    setState(() {
      _isFirstTimeUser = true;
    });
  }

  void _navigateToNextScreen() {
    // Prevent multiple navigations
    if (!mounted) return;

    // Navigate based on user status
    if (_isFirstTimeUser) {
      Navigator.pushReplacementNamed(context, '/onboarding-screen');
    } else {
      Navigator.pushReplacementNamed(context, '/home-screen');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Animated Logo
                  AnimatedLogoWidget(
                    fadeAnimation: _fadeInAnimation,
                    scaleAnimation: _scaleAnimation,
                  ),

                  SizedBox(height: 4.h),

                  // App Name
                  FadeTransition(
                    opacity: _fadeInAnimation,
                    child: Text(
                      'Bone Fracture Detector',
                      style: AppTheme.lightTheme.textTheme.headlineMedium
                          ?.copyWith(
                        color: AppTheme.primary700,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 1.h),

                  // Tagline
                  FadeTransition(
                    opacity: _fadeInAnimation,
                    child: Text(
                      'Advanced AI-powered fracture detection',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.neutral600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const Spacer(flex: 1),

                  // Loading Progress
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: LoadingProgressWidget(
                      progress: _loadingProgress,
                      fadeAnimation: _fadeInAnimation,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Loading Status Text
                  FadeTransition(
                    opacity: _fadeInAnimation,
                    child: Text(
                      _getLoadingStatusText(),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.neutral600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const Spacer(flex: 2),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getLoadingStatusText() {
    if (_loadingProgress < 0.3) {
      return 'Initializing application...';
    } else if (_loadingProgress < 0.6) {
      return 'Loading 3D reconstruction components...';
    } else if (_loadingProgress < 0.9) {
      return 'Preparing ML detection models...';
    } else {
      return 'Almost ready...';
    }
  }
}
