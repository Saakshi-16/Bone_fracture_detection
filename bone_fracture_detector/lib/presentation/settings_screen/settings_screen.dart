import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/settings_item_widget.dart';
import './widgets/settings_search_widget.dart';
import './widgets/settings_section_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _searchQuery = '';
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'English';
  String _processingQuality = 'Balanced';
  bool _showAnnotations = true;
  String _measurementUnit = 'Millimeters (mm)';
  bool _autoBackup = false;

  final List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Chinese',
    'Japanese'
  ];
  final List<String> _processingQualities = [
    'Fast',
    'Balanced',
    'High Quality'
  ];
  final List<String> _measurementUnits = [
    'Millimeters (mm)',
    'Centimeters (cm)'
  ];

  void _updateSearchQuery(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  List<Widget> _getFilteredSettings() {
    if (_searchQuery.isEmpty) {
      return _buildAllSettings();
    }

    final List<Widget> filteredSettings = [];
    final query = _searchQuery.toLowerCase();

    // Account settings
    if ('account'.contains(query) ||
        'profile'.contains(query) ||
        'email'.contains(query) ||
        'password'.contains(query)) {
      filteredSettings.add(
        SettingsSectionWidget(
          title: 'Account',
          children: _buildAccountSettings(),
        ),
      );
    }

    // Application settings
    if ('application'.contains(query) ||
        'theme'.contains(query) ||
        'dark mode'.contains(query) ||
        'notifications'.contains(query) ||
        'language'.contains(query)) {
      filteredSettings.add(
        SettingsSectionWidget(
          title: 'Application',
          children: _buildApplicationSettings(),
        ),
      );
    }

    // Analysis settings
    if ('analysis'.contains(query) ||
        'processing'.contains(query) ||
        'quality'.contains(query) ||
        'annotations'.contains(query) ||
        'measurement'.contains(query) ||
        'units'.contains(query)) {
      filteredSettings.add(
        SettingsSectionWidget(
          title: 'Analysis',
          children: _buildAnalysisSettings(),
        ),
      );
    }

    // Data Management settings
    if ('data'.contains(query) ||
        'storage'.contains(query) ||
        'backup'.contains(query) ||
        'export'.contains(query) ||
        'import'.contains(query) ||
        'delete'.contains(query)) {
      filteredSettings.add(
        SettingsSectionWidget(
          title: 'Data Management',
          children: _buildDataManagementSettings(),
        ),
      );
    }

    // If no section headers match, search individual settings
    if (filteredSettings.isEmpty) {
      // Account settings items
      final accountItems = _buildAccountSettings().where((widget) {
        if (widget is SettingsItemWidget) {
          return widget.title.toLowerCase().contains(query) ||
              (widget.subtitle?.toLowerCase().contains(query) ?? false);
        }
        return false;
      }).toList();

      if (accountItems.isNotEmpty) {
        filteredSettings.add(
          SettingsSectionWidget(
            title: 'Account',
            children: accountItems,
          ),
        );
      }

      // Application settings items
      final applicationItems = _buildApplicationSettings().where((widget) {
        if (widget is SettingsItemWidget) {
          return widget.title.toLowerCase().contains(query) ||
              (widget.subtitle?.toLowerCase().contains(query) ?? false);
        }
        return false;
      }).toList();

      if (applicationItems.isNotEmpty) {
        filteredSettings.add(
          SettingsSectionWidget(
            title: 'Application',
            children: applicationItems,
          ),
        );
      }

      // Analysis settings items
      final analysisItems = _buildAnalysisSettings().where((widget) {
        if (widget is SettingsItemWidget) {
          return widget.title.toLowerCase().contains(query) ||
              (widget.subtitle?.toLowerCase().contains(query) ?? false);
        }
        return false;
      }).toList();

      if (analysisItems.isNotEmpty) {
        filteredSettings.add(
          SettingsSectionWidget(
            title: 'Analysis',
            children: analysisItems,
          ),
        );
      }

      // Data Management settings items
      final dataItems = _buildDataManagementSettings().where((widget) {
        if (widget is SettingsItemWidget) {
          return widget.title.toLowerCase().contains(query) ||
              (widget.subtitle?.toLowerCase().contains(query) ?? false);
        }
        return false;
      }).toList();

      if (dataItems.isNotEmpty) {
        filteredSettings.add(
          SettingsSectionWidget(
            title: 'Data Management',
            children: dataItems,
          ),
        );
      }
    }

    if (filteredSettings.isEmpty) {
      return [
        SizedBox(height: 32),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: 'search_off',
                color: AppTheme.neutral500,
                size: 64,
              ),
              SizedBox(height: 16),
              Text(
                'No settings found',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.neutral600,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Try a different search term',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.neutral500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ];
    }

    return filteredSettings;
  }

  List<Widget> _buildAllSettings() {
    return [
      SettingsSectionWidget(
        title: 'Account',
        children: _buildAccountSettings(),
      ),
      SettingsSectionWidget(
        title: 'Application',
        children: _buildApplicationSettings(),
      ),
      SettingsSectionWidget(
        title: 'Analysis',
        children: _buildAnalysisSettings(),
      ),
      SettingsSectionWidget(
        title: 'Data Management',
        children: _buildDataManagementSettings(),
      ),
    ];
  }

  List<Widget> _buildAccountSettings() {
    return [
      SettingsItemWidget(
        iconName: 'person',
        title: 'Profile Information',
        subtitle: 'Manage your personal information',
        onTap: () {
          _showComingSoonDialog('Profile Information');
        },
      ),
      SettingsItemWidget(
        iconName: 'email',
        title: 'Email Address',
        subtitle: 'Update your email address',
        onTap: () {
          _showComingSoonDialog('Email Address');
        },
      ),
      SettingsItemWidget(
        iconName: 'lock',
        title: 'Change Password',
        subtitle: 'Update your password',
        onTap: () {
          _showComingSoonDialog('Change Password');
        },
      ),
SettingsItemWidget(
        iconName: 'security',
        title: 'Two-Factor Authentication',
        subtitle: 'Add an extra layer of security',
        onTap: () {
          _showComingSoonDialog('Two-Factor Authentication');
        },
        trailing: Switch(
          value: false,
          onChanged: (value) {
            _showComingSoonDialog('Two-Factor Authentication');
          },
        ),
    ];
  }

  List<Widget> _buildApplicationSettings() {
    return [
SettingsItemWidget(
        iconName: 'dark_mode',
        title: 'Dark Mode',
        subtitle: 'Toggle between light and dark theme',
        onTap: () {},
        trailing: Switch(
          value: _isDarkMode,
          onChanged: (value) {
            setState(() {
              _isDarkMode = value;
            });
          },
        ),
      ),
SettingsItemWidget(
        iconName: 'notifications',
        title: 'Notifications',
        subtitle: 'Manage app notifications',
        onTap: () {},
        trailing: Switch(
          value: _notificationsEnabled,
          onChanged: (value) {
            setState(() {
              _notificationsEnabled = value;
            });
          },
        ),
      ),
      SettingsItemWidget(
        iconName: 'language',
        title: 'Language',
        subtitle: 'Select your preferred language',
        value: _selectedLanguage,
        onTap: () {
          _showLanguageSelectionDialog();
        },
      ),
      SettingsItemWidget(
        iconName: 'help',
        title: 'Help & Support',
        subtitle: 'Get assistance and view documentation',
        onTap: () {
          _showComingSoonDialog('Help & Support');
        },
      ),
      SettingsItemWidget(
        iconName: 'info',
        title: 'About',
        subtitle: 'App version and information',
        onTap: () {
          _showAboutDialog();
        },
      ),
    ];
  }

  List<Widget> _buildAnalysisSettings() {
    return [
      SettingsItemWidget(
        iconName: 'speed',
        title: 'Processing Quality',
        subtitle: 'Balance between speed and accuracy',
        value: _processingQuality,
        onTap: () {
          _showProcessingQualityDialog();
        },
      ),
SettingsItemWidget(
        iconName: 'visibility',
        title: 'Show Annotations',
        subtitle: 'Display fracture annotations on X-rays',
        onTap: () {},
        trailing: Switch(
          value: _showAnnotations,
          onChanged: (value) {
            setState(() {
              _showAnnotations = value;
            });
          },
        ),
      ),
      SettingsItemWidget(
        iconName: 'straighten',
        title: 'Measurement Units',
        subtitle: 'Set your preferred measurement units',
        value: _measurementUnit,
        onTap: () {
          _showMeasurementUnitDialog();
        },
      ),
      SettingsItemWidget(
        iconName: 'tune',
        title: 'Detection Sensitivity',
        subtitle: 'Adjust fracture detection sensitivity',
        onTap: () {
          _showSensitivityDialog();
        },
      ),
    ];
  }

  List<Widget> _buildDataManagementSettings() {
    return [
      SettingsItemWidget(
        iconName: 'storage',
        title: 'Storage Usage',
        subtitle: '245 MB used (12 X-rays)',
        onTap: () {
          _showStorageDetailsDialog();
        },
      ),
SettingsItemWidget(
        iconName: 'backup',
        title: 'Auto Backup',
        subtitle: 'Automatically backup your data',
        onTap: () {},
        trailing: Switch(
          value: _autoBackup,
          onChanged: (value) {
            setState(() {
              _autoBackup = value;
            });
            if (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Auto backup enabled'),
                  duration: Duration(seconds: 2),
                ),
              );
            }
          },
        ),
      ),
      SettingsItemWidget(
        iconName: 'cloud_download',
        title: 'Export Data',
        subtitle: 'Export your data to a file',
        onTap: () {
          _showExportDialog();
        },
      ),
      SettingsItemWidget(
        iconName: 'cloud_upload',
        title: 'Import Data',
        subtitle: 'Import data from a file',
        onTap: () {
          _showImportDialog();
        },
      ),
      SettingsItemWidget(
        iconName: 'delete_forever',
        title: 'Clear All Data',
        subtitle: 'Permanently delete all your data',
        textColor: AppTheme.error600,
        onTap: () {
          _showClearDataConfirmationDialog();
        },
      ),
    ];
  }

  void _showLanguageSelectionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Language',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _languages.length,
            itemBuilder: (context, index) {
              final language = _languages[index];
              return RadioListTile<String>(
                title: Text(language,
                    style: AppTheme.lightTheme.textTheme.bodyLarge),
                value: language,
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.pop(context);
                },
                activeColor: AppTheme.primary600,
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  void _showProcessingQualityDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Processing Quality',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Higher quality provides more accurate results but takes longer to process.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 16),
            Container(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _processingQualities.length,
                itemBuilder: (context, index) {
                  final quality = _processingQualities[index];
                  return RadioListTile<String>(
                    title: Text(quality,
                        style: AppTheme.lightTheme.textTheme.bodyLarge),
                    subtitle: Text(_getQualityDescription(quality),
                        style: AppTheme.lightTheme.textTheme.bodySmall),
                    value: quality,
                    groupValue: _processingQuality,
                    onChanged: (value) {
                      if (value == 'High Quality') {
                        Navigator.pop(context);
                        _showQualityConfirmationDialog(value!);
                      } else {
                        setState(() {
                          _processingQuality = value!;
                        });
                        Navigator.pop(context);
                      }
                    },
                    activeColor: AppTheme.primary600,
                  );
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  String _getQualityDescription(String quality) {
    switch (quality) {
      case 'Fast':
        return 'Faster processing with reduced accuracy';
      case 'Balanced':
        return 'Recommended for most use cases';
      case 'High Quality':
        return 'Maximum accuracy with longer processing time';
      default:
        return '';
    }
  }

  void _showQualityConfirmationDialog(String quality) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Change',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Text(
          'High Quality mode will significantly increase processing time for each X-ray. This may impact battery life and device performance. Are you sure you want to continue?',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _processingQuality = quality;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Processing quality set to High Quality'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showMeasurementUnitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Measurement Units',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Container(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _measurementUnits.length,
            itemBuilder: (context, index) {
              final unit = _measurementUnits[index];
              return RadioListTile<String>(
                title:
                    Text(unit, style: AppTheme.lightTheme.textTheme.bodyLarge),
                value: unit,
                groupValue: _measurementUnit,
                onChanged: (value) {
                  setState(() {
                    _measurementUnit = value!;
                  });
                  Navigator.pop(context);
                },
                activeColor: AppTheme.primary600,
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  void _showSensitivityDialog() {
    double sensitivity = 0.7; // Default value

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text('Detection Sensitivity',
                style: AppTheme.lightTheme.textTheme.titleMedium),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Adjust the sensitivity of fracture detection. Higher sensitivity may detect more subtle fractures but could increase false positives.',
                  style: AppTheme.lightTheme.textTheme.bodyMedium,
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Low', style: AppTheme.lightTheme.textTheme.bodySmall),
                    Text('High',
                        style: AppTheme.lightTheme.textTheme.bodySmall),
                  ],
                ),
                Slider(
                  value: sensitivity,
                  min: 0.0,
                  max: 1.0,
                  divisions: 10,
                  label: '${(sensitivity * 100).round()}%',
                  onChanged: (value) {
                    setState(() {
                      sensitivity = value;
                    });
                  },
                ),
                SizedBox(height: 8),
                Text(
                  sensitivity < 0.3
                      ? 'Lower sensitivity: Fewer false positives, may miss subtle fractures'
                      : sensitivity > 0.7
                          ? 'Higher sensitivity: Better detection of subtle fractures, more false positives'
                          : 'Balanced: Recommended for most use cases',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.neutral600,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.primary600,
                    )),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Detection sensitivity updated'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showStorageDetailsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Storage Usage',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'image',
                color: AppTheme.primary600,
              ),
              title: Text('X-Ray Images',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('12 items',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              trailing: Text('180 MB',
                  style: AppTheme.lightTheme.textTheme.bodyMedium),
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'description',
                color: AppTheme.info600,
              ),
              title: Text('Analysis Results',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('12 items',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              trailing: Text('45 MB',
                  style: AppTheme.lightTheme.textTheme.bodyMedium),
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'settings',
                color: AppTheme.neutral600,
              ),
              title: Text('App Data',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('Settings and cache',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              trailing: Text('20 MB',
                  style: AppTheme.lightTheme.textTheme.bodyMedium),
            ),
            Divider(),
            ListTile(
              title: Text('Total',
                  style: AppTheme.lightTheme.textTheme.titleSmall),
              trailing: Text('245 MB',
                  style: AppTheme.lightTheme.textTheme.titleSmall),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showClearCacheDialog();
            },
            child: Text('Clear Cache'),
          ),
        ],
      ),
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear Cache',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Text(
          'This will clear temporary files and cached data. Your X-rays and analysis results will not be affected.',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Cache cleared successfully'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Export Data',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Choose what data you want to export:',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 16),
            CheckboxListTile(
              title: Text('X-Ray Images',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('All captured X-ray images',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              value: true,
              onChanged: (value) {},
              activeColor: AppTheme.primary600,
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile(
              title: Text('Analysis Results',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('Fracture detection results and annotations',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              value: true,
              onChanged: (value) {},
              activeColor: AppTheme.primary600,
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile(
              title: Text('App Settings',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              subtitle: Text('Your preferences and configurations',
                  style: AppTheme.lightTheme.textTheme.bodySmall),
              value: false,
              onChanged: (value) {},
              activeColor: AppTheme.primary600,
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Data exported successfully'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Text('Export'),
          ),
        ],
      ),
    );
  }

  void _showImportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Import Data',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'cloud_upload',
              color: AppTheme.primary600,
              size: 48,
            ),
            SizedBox(height: 16),
            Text(
              'Select a backup file to import data from your device.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            OutlinedButton.icon(
              icon: CustomIconWidget(
                iconName: 'folder_open',
                color: AppTheme.primary600,
              ),
              label: Text('Browse Files'),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('File browser would open here'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  void _showClearDataConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear All Data',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              color: AppTheme.error600,
            )),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'warning',
              color: AppTheme.warning500,
              size: 48,
            ),
            SizedBox(height: 16),
            Text(
              'Warning: This action cannot be undone!',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              'All your X-rays, analysis results, and app settings will be permanently deleted. Consider exporting your data before proceeding.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            TextField(
              decoration: InputDecoration(
                hintText: 'Type "DELETE" to confirm',
                border: OutlineInputBorder(),
              ),
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('This is a demo. No data was deleted.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error600,
            ),
            child: Text('Delete Everything'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('About', style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.primary100,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'healing',
                  color: AppTheme.primary700,
                  size: 48,
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Bone Fracture Detector',
              style: AppTheme.lightTheme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Version 1.0.0',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.neutral600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            Text(
              'An application that captures radiographs (X-rays) via camera input, reconstructs the 3D structure of bones, and detects fractured parts using a trained computer vision model.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    CustomIconWidget(
                      iconName: 'privacy_tip',
                      color: AppTheme.primary600,
                      size: 24,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Privacy Policy',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.primary600,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    CustomIconWidget(
                      iconName: 'description',
                      color: AppTheme.primary600,
                      size: 24,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Terms of Use',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.primary600,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    CustomIconWidget(
                      iconName: 'code',
                      color: AppTheme.primary600,
                      size: 24,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Licenses',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.primary600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Coming Soon',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'engineering',
              color: AppTheme.primary600,
              size: 48,
            ),
            SizedBox(height: 16),
            Text(
              '$feature is coming soon!',
              style: AppTheme.lightTheme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'This feature is currently under development and will be available in a future update.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.primary600,
                )),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings',
            style: AppTheme.lightTheme.textTheme.titleLarge
                ?.copyWith(color: Colors.white)),
        leading: IconButton(
          icon: const CustomIconWidget(
              iconName: 'arrow_back', color: Colors.white),
          onPressed: () => Navigator.pushNamed(context, '/home-screen'),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SettingsSearchWidget(
              onSearch: _updateSearchQuery,
              initialValue: _searchQuery,
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: _getFilteredSettings(),
            ),
          ),
        ],
      ),
    );
  }
}
