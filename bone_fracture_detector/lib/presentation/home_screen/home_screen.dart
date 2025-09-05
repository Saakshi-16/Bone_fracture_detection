import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/action_card_widget.dart';
import './widgets/pulsing_capture_button_widget.dart';
import './widgets/recent_activity_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Mock data for recent activity
  final List<Map<String, dynamic>> _recentActivity = [
    {
      "id": 1,
      "imageUrl":
          "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(hours: 2)),
      "bodyRegion": "Left Arm",
      "result": "Fracture Detected",
      "severity": "Moderate",
    },
    {
      "id": 2,
      "imageUrl":
          "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 1)),
      "bodyRegion": "Right Leg",
      "result": "No Fracture",
      "severity": "None",
    },
    {
      "id": 3,
      "imageUrl":
          "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 3)),
      "bodyRegion": "Chest",
      "result": "Fracture Detected",
      "severity": "Severe",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bone Fracture Detector',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const CustomIconWidget(
              iconName: 'settings',
              color: Colors.white,
            ),
            onPressed: () => Navigator.pushNamed(context, '/settings-screen'),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome section
                _buildWelcomeSection(),

                const SizedBox(height: 24),

                // Recent activity section
                _buildRecentActivitySection(),

                const SizedBox(height: 32),

                // Main actions section
                _buildMainActionsSection(),

                const SizedBox(height: 24),

                // Additional actions section
                _buildAdditionalActionsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back',
          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
            color: AppTheme.neutral600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'What would you like to do today?',
          style: AppTheme.lightTheme.textTheme.displaySmall,
        ),
      ],
    );
  }

  Widget _buildRecentActivitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Activity',
              style: AppTheme.lightTheme.textTheme.titleMedium,
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/history-gallery-screen'),
              child: Text(
                'View All',
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.primary700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _recentActivity.isEmpty
            ? _buildEmptyRecentActivity()
            : SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _recentActivity.length,
                  itemBuilder: (context, index) {
                    final item = _recentActivity[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < _recentActivity.length - 1 ? 12.0 : 0,
                      ),
                      child: RecentActivityCardWidget(
                        id: item["id"],
                        imageUrl: item["imageUrl"],
                        captureDate: item["captureDate"],
                        bodyRegion: item["bodyRegion"],
                        result: item["result"],
                        severity: item["severity"],
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/results-screen',
                          arguments: item["id"],
                        ),
                      ),
                    );
                  },
                ),
              ),
      ],
    );
  }

  Widget _buildEmptyRecentActivity() {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.neutral100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.neutral300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CustomIconWidget(
            iconName: 'history',
            color: AppTheme.neutral500,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            'No recent activity',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.neutral600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your recent scans will appear here',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.neutral500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainActionsSection() {
    return Column(
      children: [
        // Capture X-ray button
        PulsingCaptureButtonWidget(
          onTap: () => Navigator.pushNamed(context, '/camera-capture-screen'),
        ),

        const SizedBox(height: 16),

        // Gallery button
        ActionCardWidget(
          title: 'X-Ray Gallery',
          description: 'View and manage your previous X-ray scans',
          iconName: 'photo_library',
          onTap: () => Navigator.pushNamed(context, '/history-gallery-screen'),
        ),
      ],
    );
  }

  Widget _buildAdditionalActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Additional Resources',
          style: AppTheme.lightTheme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildResourceCard(
                title: 'Help & Tutorials',
                iconName: 'help_outline',
                color: AppTheme.info600,
                onTap: () {
                  // Show help dialog
                  _showHelpDialog(context);
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildResourceCard(
                title: '3D Bone Models',
                iconName: '3d_rotation',
                color: AppTheme.success600,
                onTap: () =>
                    Navigator.pushNamed(context, '/3d-interaction-screen'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildResourceCard({
    required String title,
    required String iconName,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withAlpha(26),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withAlpha(77)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const CustomIconWidget(
              iconName: 'help_outline',
              color: AppTheme.primary700,
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              'Help & Tutorials',
              style: AppTheme.lightTheme.textTheme.titleMedium,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHelpItem(
              title: 'How to capture an X-ray',
              description:
                  'Learn how to properly position and capture X-ray images',
              iconName: 'camera_alt',
            ),
            const SizedBox(height: 16),
            _buildHelpItem(
              title: 'Understanding results',
              description: 'Guide to interpreting fracture detection results',
              iconName: 'analytics',
            ),
            const SizedBox(height: 16),
            _buildHelpItem(
              title: 'Using 3D models',
              description: 'How to interact with 3D bone models',
              iconName: '3d_rotation',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                color: AppTheme.primary700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem({
    required String title,
    required String description,
    required String iconName,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomIconWidget(
          iconName: iconName,
          color: AppTheme.primary600,
          size: 24,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.lightTheme.textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: AppTheme.lightTheme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
