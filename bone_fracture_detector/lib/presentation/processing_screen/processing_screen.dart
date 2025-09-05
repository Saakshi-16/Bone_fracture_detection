import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/animated_bone_widget.dart';
import './widgets/circular_progress_indicator_widget.dart';
import './widgets/processing_info_card.dart';
import './widgets/processing_phase_indicator.dart';

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({Key? key}) : super(key: key);

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _phaseController;
  late AnimationController _boneAnimationController;
  late Animation<double> _progressAnimation;

  int _currentPhase = 0;
  final List<String> _phases = [
    'Image Enhancement',
    '2D Analysis',
    '3D Reconstruction',
    'Fracture Detection'
  ];

  final List<String> _phaseDescriptions = [
    'Enhancing image quality and removing noise for better analysis...',
    'Analyzing bone structure in 2D to identify key anatomical features...',
    'Building a detailed 3D model of the bone structure from X-ray data...',
    'Applying machine learning algorithms to detect potential fractures...'
  ];

  int _estimatedSecondsRemaining = 120;
  Timer? _timer;
  bool _isLongProcessing = false;

  @override
  void initState() {
    super.initState();

    // Initialize controllers
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 120),
    );

    _phaseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );

    _boneAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _progressController, curve: Curves.easeInOut));

    // Start animations
    _progressController.forward();
    _phaseController.forward();

    // Setup timer for countdown
    _timer = Timer.periodic(const Duration(seconds: 1), _updateRemainingTime);

    // Listen to phase changes
    _phaseController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (_currentPhase < _phases.length - 1) {
          setState(() {
            _currentPhase++;
          });
          _phaseController.reset();
          _phaseController.forward();
        }
      }
    });

    // Listen to progress completion
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // If processing is taking longer than expected
        if (_currentPhase < _phases.length - 1) {
          setState(() {
            _isLongProcessing = true;
          });
          // Extend the progress animation
          _progressController.duration = const Duration(seconds: 60);
          _progressController.forward(from: 0.75);
        } else {
          // Navigate to results screen when complete
          _navigateToResults();
        }
      }
    });
  }

  void _updateRemainingTime(Timer timer) {
    if (_estimatedSecondsRemaining > 0) {
      setState(() {
        _estimatedSecondsRemaining--;
      });
    } else {
      timer.cancel();
    }
  }

  void _navigateToResults() {
    Navigator.pushReplacementNamed(context, '/results-screen');
  }

  void _cancelProcessing() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Processing?',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Text(
          'Are you sure you want to cancel the current processing? All progress will be lost.',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Continue Processing',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                )),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error600,
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/camera-capture-screen');
            },
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                )),
          ),
        ],
      ),
    );
  }

  String _formatTimeRemaining(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _progressController.dispose();
    _phaseController.dispose();
    _boneAnimationController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _cancelProcessing();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Processing X-Ray',
              style: AppTheme.lightTheme.textTheme.titleLarge
                  ?.copyWith(color: Colors.white)),
          leading: IconButton(
            icon: const CustomIconWidget(
                iconName: 'arrow_back', color: Colors.white),
            onPressed: _cancelProcessing,
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 16),
                        // Main progress indicator with bone animation
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Background circle
                            Container(
                              width: 70.w,
                              height: 70.w,
                              decoration: BoxDecoration(
                                color: AppTheme.primary50,
                                shape: BoxShape.circle,
                              ),
                            ),

                            // Animated bone visualization
                            SizedBox(
                              width: 60.w,
                              height: 60.w,
                              child: AnimatedBoneWidget(
                                controller: _boneAnimationController,
                                progress: _progressAnimation,
                                currentPhase: _currentPhase,
                              ),
                            ),

                            // Circular progress indicator
                            SizedBox(
                              width: 70.w,
                              height: 70.w,
                              child: AnimatedBuilder(
                                animation: _progressAnimation,
                                builder: (context, child) {
                                  return CircularProgressIndicatorWidget(
                                    progress: _progressAnimation.value,
                                  );
                                },
                              ),
                            ),

                            // Percentage text
                            AnimatedBuilder(
                              animation: _progressAnimation,
                              builder: (context, child) {
                                final percentage =
                                    (_progressAnimation.value * 100).toInt();
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '$percentage%',
                                      style: AppTheme
                                          .lightTheme.textTheme.displayMedium
                                          ?.copyWith(
                                        color: AppTheme.primary700,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Complete',
                                      style: AppTheme
                                          .lightTheme.textTheme.bodyMedium
                                          ?.copyWith(
                                        color: AppTheme.neutral600,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Time remaining indicator
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppTheme.primary100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CustomIconWidget(
                                iconName: 'timer',
                                color: AppTheme.primary700,
                                size: 24,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Estimated time remaining: ${_formatTimeRemaining(_estimatedSecondsRemaining)}',
                                style: AppTheme.lightTheme.textTheme.bodyLarge
                                    ?.copyWith(
                                  color: AppTheme.primary700,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Processing phases indicator
                        ProcessingPhaseIndicator(
                          phases: _phases,
                          currentPhase: _currentPhase,
                          progress: _phaseController.value,
                        ),

                        const SizedBox(height: 24),

                        // Current phase description
                        ProcessingInfoCard(
                          title: _phases[_currentPhase],
                          description: _phaseDescriptions[_currentPhase],
                          icon: _getPhaseIcon(_currentPhase),
                        ),

                        // Additional information for long processing
                        if (_isLongProcessing) ...[
                          const SizedBox(height: 24),
                          ProcessingInfoCard(
                            title: 'Complex Analysis in Progress',
                            description:
                                'This X-ray requires more detailed analysis due to its complexity. Our AI is working hard to ensure accurate results.',
                            icon: 'psychology',
                            backgroundColor: AppTheme.info100,
                            iconColor: AppTheme.info600,
                          ),
                        ],

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom action area
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lightTheme.shadowColor.withAlpha(26),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _cancelProcessing,
                        icon: const CustomIconWidget(
                          iconName: 'cancel',
                          color: AppTheme.error600,
                        ),
                        label: Text('Cancel',
                            style: TextStyle(color: AppTheme.error600)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppTheme.error600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getPhaseIcon(int phase) {
    switch (phase) {
      case 0:
        return 'auto_fix_high';
      case 1:
        return 'analytics';
      case 2:
        return 'view_in_ar';
      case 3:
        return 'search';
      default:
        return 'science';
    }
  }
}
