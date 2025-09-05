import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/permission_button_widget.dart';
import './widgets/permission_explanation_widget.dart';
import './widgets/permission_illustration_widget.dart';
import 'widgets/permission_button_widget.dart';
import 'widgets/permission_explanation_widget.dart';
import 'widgets/permission_illustration_widget.dart';

class PermissionRequestScreen extends StatefulWidget {
  const PermissionRequestScreen({Key? key}) : super(key: key);

  @override
  State<PermissionRequestScreen> createState() => _PermissionRequestScreenState();
}

class _PermissionRequestScreenState extends State<PermissionRequestScreen> {
  bool _isLoading = false;

  void _handleGrantAccess() {
    setState(() {
      _isLoading = true;
    });

    // Simulate permission request
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
      
      // Navigate to home screen after permission granted
      Navigator.pushNamed(context, '/home-screen');
    });
  }

  void _handleNotNow() {
    _showPermissionDeniedDialog();
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Camera Access Required',
            style: AppTheme.lightTheme.textTheme.titleMedium,
          ),
content: Text(
             'This app needs camera access to capture X-ray images for fracture detection. Without this permission, you\'won\'t be able to analyze X-rays.\n\nYou can enable camera access in your device settings at any time.',
             style: AppTheme.lightTheme.textTheme.bodyMedium,
           ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Maybe Later',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.neutral700,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _handleGrantAccess();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary700,
              ),
              child: Text(
                'Grant Access',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // App bar with back button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const CustomIconWidget(
                      iconName: 'arrow_back',
                      color: AppTheme.neutral800,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const Spacer(),
                ],
              ),
            ),
            
            // Main content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 2.h),
                      
                      // Title
                      Text(
                        'Camera Permission Required',
                        style: AppTheme.lightTheme.textTheme.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      
                      SizedBox(height: 3.h),
                      
                      // Illustration
                      const PermissionIllustrationWidget(),
                      
                      SizedBox(height: 4.h),
                      
                      // Explanation
                      const PermissionExplanationWidget(),
                      
                      SizedBox(height: 6.h),
                    ],
                  ),
                ),
              ),
            ),
            
            // Bottom buttons
            PermissionButtonWidget(
              onGrantAccess: _handleGrantAccess,
              onNotNow: _handleNotNow,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}