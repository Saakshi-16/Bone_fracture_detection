import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import './widgets/onboarding_page_widget.dart';
import './widgets/page_indicator_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Capture X-Ray Images",
      "description":
          "Take a photo of any X-ray using your device's camera or upload existing images for analysis.",
      "imageUrl":
          "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "3D Bone Reconstruction",
      "description":
          "Our advanced technology creates detailed 3D models of bones from your X-ray images.",
      "imageUrl":
          "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "Fracture Detection",
      "description":
          "AI-powered analysis identifies potential fractures with high accuracy and highlights them for review.",
      "imageUrl":
          "https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop",
    },
    {
      "title": "Detailed Reports",
      "description":
          "Get comprehensive reports with fracture location, severity assessment, and treatment recommendations.",
      "imageUrl":
          "https://images.unsplash.com/photo-1583468982228-19f19164aee2?q=80&w=1000&auto=format&fit=crop",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      int page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToNextScreen() {
    Navigator.pushReplacementNamed(context, '/permission-request-screen');
  }

  void _skipOnboarding() {
    Navigator.pushReplacementNamed(context, '/permission-request-screen');
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToNextScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _onboardingData.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text(
                    'Skip',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.primary600,
                    ),
                  ),
                ),
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(
                    title: _onboardingData[index]["title"],
                    description: _onboardingData[index]["description"],
                    imageUrl: _onboardingData[index]["imageUrl"],
                  );
                },
              ),
            ),

            // Bottom navigation and indicators
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Page indicators
                  PageIndicatorWidget(
                    pageCount: _onboardingData.length,
                    currentPage: _currentPage,
                  ),

                  const SizedBox(height: 32),

                  // Next or Get Started button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLastPage ? _navigateToNextScreen : _nextPage,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        isLastPage ? 'Get Started' : 'Next',
                        style:
                            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
