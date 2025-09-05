import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../widgets/custom_image_widget.dart';
import './widgets/bone_model_widget.dart';
import './widgets/control_toolbar_widget.dart';
import './widgets/fracture_info_card_widget.dart';
import './widgets/measurement_tool_widget.dart';
import './widgets/original_xray_thumbnail_widget.dart';
import './widgets/transparency_slider_widget.dart';
import './widgets/view_mode_selector_widget.dart';

class ThreeDInteractionScreen extends StatefulWidget {
  const ThreeDInteractionScreen({Key? key}) : super(key: key);

  @override
  State<ThreeDInteractionScreen> createState() =>
      _ThreeDInteractionScreenState();
}

class _ThreeDInteractionScreenState extends State<ThreeDInteractionScreen>
    with SingleTickerProviderStateMixin {
  // View mode state
  String _currentViewMode = 'Solid';
  double _transparencyLevel = 0.7;
  bool _showMeasurementTool = false;
  bool _isGuidedTourActive = false;
  int _currentFractureIndex = 0;
  bool _showOriginalXRay = false;

  // Animation controller for guided tour
  late AnimationController _tourController;

  // Mock data for fracture points
  final List<Map<String, dynamic>> _fracturePoints = [
    {
      "id": 1,
      "position": const Offset(0.3, 0.4), // Normalized position on the model
      "severity": "Severe",
      "description": "Complete transverse fracture of the radius",
      "measurements": "2.3 cm displacement",
      "color": AppTheme.error600,
    },
    {
      "id": 2,
      "position": const Offset(0.5, 0.6),
      "severity": "Moderate",
      "description": "Oblique fracture of the ulna",
      "measurements": "1.1 cm displacement",
      "color": AppTheme.warning500,
    },
    {
      "id": 3,
      "position": const Offset(0.7, 0.3),
      "severity": "Mild",
      "description": "Hairline fracture of the distal radius",
      "measurements": "No displacement",
      "color": AppTheme.info600,
    },
  ];

  // Mock data for bone model
  final Map<String, dynamic> _boneModelData = {
    "name": "Left Forearm",
    "region": "Radius and Ulna",
    "captureDate": DateTime.now().subtract(const Duration(days: 2)),
    "originalXRayUrl":
        "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
    "modelUrl":
        "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop", // Placeholder for 3D model
  };

  @override
  void initState() {
    super.initState();
    _tourController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addListener(() {
        if (_isGuidedTourActive && _tourController.isCompleted) {
          _moveToNextFracture();
        }
      });
  }

  @override
  void dispose() {
    _tourController.dispose();
    super.dispose();
  }

  void _changeViewMode(String mode) {
    setState(() {
      _currentViewMode = mode;
      // Provide haptic feedback when changing view mode
      HapticFeedback.mediumImpact();
    });
  }

  void _updateTransparency(double value) {
    setState(() {
      _transparencyLevel = value;
    });
  }

  void _toggleMeasurementTool() {
    setState(() {
      _showMeasurementTool = !_showMeasurementTool;
      // Provide haptic feedback when toggling measurement tool
      HapticFeedback.selectionClick();
    });
  }

  void _resetView() {
    setState(() {
      _currentViewMode = 'Solid';
      _transparencyLevel = 0.7;
      _showMeasurementTool = false;
      // Provide haptic feedback when resetting view
      HapticFeedback.mediumImpact();
    });
  }

  void _toggleGuidedTour() {
    setState(() {
      _isGuidedTourActive = !_isGuidedTourActive;
      if (_isGuidedTourActive) {
        _currentFractureIndex = 0;
        _startGuidedTourForCurrentFracture();
      } else {
        _tourController.stop();
      }
    });
  }

  void _startGuidedTourForCurrentFracture() {
    _tourController.reset();
    _tourController.forward();
    // Provide haptic feedback when focusing on a fracture
    HapticFeedback.heavyImpact();
  }

  void _moveToNextFracture() {
    setState(() {
      if (_currentFractureIndex < _fracturePoints.length - 1) {
        _currentFractureIndex++;
        _startGuidedTourForCurrentFracture();
      } else {
        _isGuidedTourActive = false;
        _tourController.stop();
      }
    });
  }

  void _toggleOriginalXRay() {
    setState(() {
      _showOriginalXRay = !_showOriginalXRay;
      // Provide haptic feedback when toggling between views
      HapticFeedback.selectionClick();
    });
  }

  void _onFracturePointTapped(int id) {
    // Find the index of the tapped fracture
    final index = _fracturePoints.indexWhere((point) => point["id"] == id);
    if (index != -1) {
      setState(() {
        _currentFractureIndex = index;
        // Provide haptic feedback when tapping on a fracture point
        HapticFeedback.heavyImpact();
      });
    }
  }

  void _navigateToResults() {
    Navigator.pushNamed(context, '/results-screen');
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> currentFracture =
        _fracturePoints[_currentFractureIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '3D Bone Visualization',
          style: AppTheme.lightTheme.textTheme.titleLarge
              ?.copyWith(color: Colors.white),
        ),
        leading: IconButton(
          icon: const CustomIconWidget(
              iconName: 'arrow_back', color: Colors.white),
          onPressed: _navigateToResults,
          tooltip: 'Back to Results',
        ),
        actions: [
          IconButton(
            icon: const CustomIconWidget(
                iconName: 'help_outline', color: Colors.white),
            onPressed: () {
              _showHelpDialog(context);
            },
            tooltip: 'Help',
          ),
        ],
      ),
      body: Column(
        children: [
          // Main 3D view area
          Expanded(
            child: Stack(
              children: [
                // 3D model or X-ray view
                _showOriginalXRay
                    ? Center(
                        child: Hero(
                          tag: 'xray_original',
                          child: CustomImageWidget(
                            imageUrl: _boneModelData["originalXRayUrl"],
                            fit: BoxFit.contain,
                          ),
                        ),
                      )
                    : BoneModelWidget(
                        viewMode: _currentViewMode,
                        transparencyLevel: _transparencyLevel,
                        fracturePoints: _fracturePoints,
                        currentFractureIndex:
                            _isGuidedTourActive ? _currentFractureIndex : null,
                        onFracturePointTapped: _onFracturePointTapped,
                      ),

                // Floating toolbar on the right
                Positioned(
                  top: 16,
                  right: 16,
                  child: ControlToolbarWidget(
                    onResetView: _resetView,
                    onToggleMeasurement: _toggleMeasurementTool,
                    onToggleGuidedTour: _toggleGuidedTour,
                    isGuidedTourActive: _isGuidedTourActive,
                    showMeasurementTool: _showMeasurementTool,
                  ),
                ),

                // View mode selector at the top
                Positioned(
                  top: 16,
                  left: 16,
                  child: ViewModeSelectorWidget(
                    currentMode: _currentViewMode,
                    onModeChanged: _changeViewMode,
                  ),
                ),

                // Original X-ray thumbnail
                Positioned(
                  bottom: 100,
                  right: 16,
                  child: OriginalXRayThumbnailWidget(
                    imageUrl: _boneModelData["originalXRayUrl"],
                    isExpanded: _showOriginalXRay,
                    onTap: _toggleOriginalXRay,
                  ),
                ),

                // Measurement tool overlay (when active)
                if (_showMeasurementTool)
                  MeasurementToolWidget(
                    onClose: _toggleMeasurementTool,
                  ),

                // Fracture information card
                if (!_showOriginalXRay)
                  Positioned(
                    bottom: 100,
                    left: 16,
                    child: FractureInfoCardWidget(
                      fracture: currentFracture,
                      isGuidedTourActive: _isGuidedTourActive,
                      onNextFracture: _moveToNextFracture,
                      hasNextFracture:
                          _currentFractureIndex < _fracturePoints.length - 1,
                    ),
                  ),
              ],
            ),
          ),

          // Transparency slider at the bottom
          if (!_showOriginalXRay)
            TransparencySliderWidget(
              value: _transparencyLevel,
              onChanged: _updateTransparency,
            ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('3D Interaction Help',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHelpItem(
                  'Rotate', 'Use two fingers to rotate the 3D model'),
              _buildHelpItem('Zoom', 'Pinch to zoom in and out'),
              _buildHelpItem('Pan', 'Drag with one finger to move the model'),
              _buildHelpItem(
                  'View Modes', 'Switch between different visualization modes'),
              _buildHelpItem('Transparency',
                  'Adjust the slider to see internal structures'),
              _buildHelpItem('Measurement', 'Tap points to measure distances'),
              _buildHelpItem(
                  'Guided Tour', 'Automatically navigate through fractures'),
              _buildHelpItem('Original X-Ray',
                  'Tap the thumbnail to toggle between 3D and X-ray'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              color: AppTheme.primary700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
