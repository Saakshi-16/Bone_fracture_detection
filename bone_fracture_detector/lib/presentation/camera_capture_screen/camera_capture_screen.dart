import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_image_widget.dart';
import './widgets/camera_controls_widget.dart';
import './widgets/capture_preview_widget.dart';
import './widgets/frame_guide_widget.dart';
import './widgets/image_quality_indicator_widget.dart';
import './widgets/positioning_guide_widget.dart';
import './widgets/stability_indicator_widget.dart';
import './widgets/toolbar_widget.dart';

class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({Key? key}) : super(key: key);

  @override
  State<CameraCaptureScreen> createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen>
    with TickerProviderStateMixin {
  bool _isCapturing = false;
  bool _showPreview = false;
  bool _isPositionOptimal = false;
  bool _isStable = true;
  bool _showGrid = false;
  bool _isFlashOn = false;
  bool _isManualFocusEnabled = false;
  double _imageQuality = 0.85; // 0.0 to 1.0 scale
  String? _capturedImageUrl;

  // Animation controllers
  late AnimationController _positioningAnimationController;
  late AnimationController _stabilityAnimationController;

  // Mock last captured image
  final String _lastCapturedImage =
      "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop";

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _positioningAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _stabilityAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    // Simulate optimal positioning after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isPositionOptimal = true;
          _positioningAnimationController.stop();
        });
      }
    });
  }

  @override
  void dispose() {
    _positioningAnimationController.dispose();
    _stabilityAnimationController.dispose();
    super.dispose();
  }

  void _toggleGrid() {
    setState(() {
      _showGrid = !_showGrid;
    });
  }

  void _toggleFlash() {
    setState(() {
      _isFlashOn = !_isFlashOn;
    });
  }

  void _toggleManualFocus() {
    setState(() {
      _isManualFocusEnabled = !_isManualFocusEnabled;
    });
  }

  void _captureImage() {
    setState(() {
      _isCapturing = true;
    });

    // Simulate capture process
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isCapturing = false;
          _showPreview = true;
          _capturedImageUrl =
              "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop";
        });
      }
    });
  }

  void _retakeImage() {
    setState(() {
      _showPreview = false;
      _capturedImageUrl = null;
    });
  }

  void _proceedToAnalysis() {
    // Navigate to processing screen
    Navigator.pushNamed(context, '/processing-screen');
  }

  void _navigateToHome() {
    Navigator.pushNamed(context, '/home-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Camera viewfinder (simulated)
            Positioned.fill(
              child: Container(
                color: Colors.black87,
                child: const Center(
                  child: CustomImageWidget(
                    imageUrl:
                        "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // Grid overlay
            if (_showGrid)
              const Positioned.fill(
                child: FrameGuideWidget(),
              ),

            // Positioning guides
            Positioned.fill(
              child: PositioningGuideWidget(
                isOptimal: _isPositionOptimal,
                animationController: _positioningAnimationController,
              ),
            ),

            // Stability indicator
            Positioned(
              top: 16,
              right: 16,
              child: StabilityIndicatorWidget(
                isStable: _isStable,
                animationController: _stabilityAnimationController,
              ),
            ),

            // Image quality indicator
            Positioned(
              top: 16,
              left: 16,
              child: ImageQualityIndicatorWidget(
                quality: _imageQuality,
              ),
            ),

            // Instructions at the top
            Positioned(
              top: 16,
              left: 0,
              right: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(153),
                  borderRadius: BorderRadius.circular(8),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 48),
                child: Text(
                  _isPositionOptimal
                      ? "Perfect! Hold steady and capture now"
                      : "Position the X-ray within the frame guides",
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Camera controls
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // Toolbar with flash, grid, and focus controls
                  ToolbarWidget(
                    isFlashOn: _isFlashOn,
                    showGrid: _showGrid,
                    isManualFocusEnabled: _isManualFocusEnabled,
                    onFlashToggle: _toggleFlash,
                    onGridToggle: _toggleGrid,
                    onManualFocusToggle: _toggleManualFocus,
                  ),

                  const SizedBox(height: 24),

                  // Camera controls row
                  CameraControlsWidget(
                    onCapture: _captureImage,
                    isCapturing: _isCapturing,
                    lastCapturedImage: _lastCapturedImage,
                    onLastImageTap: () {
                      Navigator.pushNamed(context, '/history-gallery-screen');
                    },
                    onHomeTap: _navigateToHome,
                  ),
                ],
              ),
            ),

            // Capture preview overlay
            if (_showPreview && _capturedImageUrl != null)
              CapturePreviewWidget(
                imageUrl: _capturedImageUrl!,
                onRetake: _retakeImage,
                onProceed: _proceedToAnalysis,
              ),
          ],
        ),
      ),
    );
  }
}
