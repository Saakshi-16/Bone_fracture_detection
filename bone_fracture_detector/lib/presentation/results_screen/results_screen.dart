import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../widgets/custom_image_widget.dart';
import './widgets/action_button_widget.dart';
import './widgets/bone_model_viewer_widget.dart';
import './widgets/finding_card_widget.dart';
import './widgets/recommendation_card_widget.dart';
import './widgets/severity_indicator_widget.dart';
import './widgets/tab_content_widget.dart';

class ResultsScreen extends StatefulWidget {
  final int? id;

  const ResultsScreen({Key? key, this.id}) : super(key: key);

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;
  Map<String, dynamic>? _resultData;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadResultData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadResultData() async {
    // Simulate loading data
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _resultData = _getMockResultData(widget.id);
      _isLoading = false;
    });
  }

  Map<String, dynamic> _getMockResultData(int? id) {
    // Mock data for results
    final List<Map<String, dynamic>> mockResults = [
      {
        "id": 1,
        "patientInfo": {
          "name": "John Doe",
          "age": 42,
          "gender": "Male",
          "patientId": "P-10042"
        },
        "scanInfo": {
          "scanDate": DateTime.now().subtract(const Duration(hours: 2)),
          "scanType": "X-Ray",
          "bodyRegion": "Left Forearm",
          "technician": "Dr. Sarah Johnson"
        },
        "findings": [
          {
            "id": 1,
            "location": "Distal Radius",
            "description":
                "Comminuted fracture of the distal radius with dorsal angulation",
            "severity": "Severe",
            "confidence": 0.94,
            "details":
                "Multiple fracture lines observed with approximately 15° dorsal angulation. Intra-articular extension present."
          },
          {
            "id": 2,
            "location": "Ulnar Styloid",
            "description": "Avulsion fracture of the ulnar styloid process",
            "severity": "Moderate",
            "confidence": 0.87,
            "details":
                "Small avulsion fracture at the base of the ulnar styloid process, likely associated with the TFCC injury."
          }
        ],
        "recommendations": [
          {
            "id": 1,
            "title": "Orthopedic Consultation",
            "description":
                "Immediate referral to orthopedic specialist for surgical evaluation",
            "urgency": "High",
            "details":
                "Given the severity and intra-articular nature of the fracture, surgical intervention may be necessary for optimal alignment and functional outcome."
          },
          {
            "id": 2,
            "title": "Immobilization",
            "description":
                "Apply sugar-tong splint with wrist in neutral position",
            "urgency": "High",
            "details":
                "Immobilize with sugar-tong splint maintaining the wrist in neutral position to prevent further displacement prior to definitive treatment."
          },
          {
            "id": 3,
            "title": "Additional Imaging",
            "description": "Consider CT scan for surgical planning",
            "urgency": "Medium",
            "details":
                "A CT scan would provide detailed information about the fracture pattern and articular involvement to guide surgical approach if indicated."
          }
        ],
        "modelUrl": "https://example.com/models/radius_fracture_3d.glb",
        "originalImageUrl":
            "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
        "annotatedImageUrl":
            "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
        "fracturePoints": [
          {"x": 0.45, "y": 0.65, "severity": "Severe"},
          {"x": 0.52, "y": 0.68, "severity": "Moderate"}
        ]
      },
      {
        "id": 2,
        "patientInfo": {
          "name": "Emily Chen",
          "age": 28,
          "gender": "Female",
          "patientId": "P-20135"
        },
        "scanInfo": {
          "scanDate": DateTime.now().subtract(const Duration(days: 1)),
          "scanType": "X-Ray",
          "bodyRegion": "Right Ankle",
          "technician": "Dr. Michael Rodriguez"
        },
        "findings": [
          {
            "id": 1,
            "location": "Lateral Malleolus",
            "description": "Oblique fracture of the lateral malleolus",
            "severity": "Moderate",
            "confidence": 0.91,
            "details":
                "Oblique fracture line through the distal fibula approximately 4cm from the tip of the lateral malleolus. No significant displacement observed."
          }
        ],
        "recommendations": [
          {
            "id": 1,
            "title": "Orthopedic Referral",
            "description":
                "Refer to orthopedics for evaluation within 3-5 days",
            "urgency": "Medium",
            "details":
                "While not requiring immediate surgical intervention, orthopedic evaluation is recommended to determine optimal management strategy."
          },
          {
            "id": 2,
            "title": "Immobilization",
            "description": "Apply short leg cast or CAM walker boot",
            "urgency": "High",
            "details":
                "Immobilize in a short leg cast or removable CAM walker boot to prevent weight-bearing and provide stability to the ankle mortise."
          },
          {
            "id": 3,
            "title": "Weight-bearing Status",
            "description": "Non-weight bearing for 2-3 weeks",
            "urgency": "Medium",
            "details":
                "Recommend non-weight bearing with crutches or walker for 2-3 weeks, followed by progressive weight bearing as directed by orthopedics."
          }
        ],
        "modelUrl": "https://example.com/models/ankle_fracture_3d.glb",
        "originalImageUrl":
            "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
        "annotatedImageUrl":
            "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
        "fracturePoints": [
          {"x": 0.58, "y": 0.42, "severity": "Moderate"}
        ]
      },
      {
        "id": 3,
        "patientInfo": {
          "name": "Robert Williams",
          "age": 65,
          "gender": "Male",
          "patientId": "P-30078"
        },
        "scanInfo": {
          "scanDate": DateTime.now().subtract(const Duration(days: 2)),
          "scanType": "X-Ray",
          "bodyRegion": "Chest",
          "technician": "Dr. Lisa Thompson"
        },
        "findings": [
          {
            "id": 1,
            "location": "5th Rib, Right",
            "description":
                "Displaced fracture of the right 5th rib at the midaxillary line",
            "severity": "Moderate",
            "confidence": 0.89,
            "details":
                "Displaced fracture with approximately 5mm offset. No evidence of pneumothorax or hemothorax."
          },
          {
            "id": 2,
            "location": "6th Rib, Right",
            "description": "Non-displaced fracture of the right 6th rib",
            "severity": "Mild",
            "confidence": 0.82,
            "details":
                "Hairline fracture identified at the posterior angle of the 6th rib. No displacement."
          },
          {
            "id": 3,
            "location": "7th Rib, Right",
            "description": "Non-displaced fracture of the right 7th rib",
            "severity": "Mild",
            "confidence": 0.78,
            "details":
                "Subtle fracture line at the lateral aspect of the 7th rib. No displacement or angulation."
          }
        ],
        "recommendations": [
          {
            "id": 1,
            "title": "Pain Management",
            "description":
                "Multimodal analgesia with scheduled acetaminophen and NSAIDs",
            "urgency": "High",
            "details":
                "Recommend scheduled acetaminophen 1000mg every 6 hours and ibuprofen 600mg every 8 hours for 5-7 days, then as needed."
          },
          {
            "id": 2,
            "title": "Pulmonary Care",
            "description": "Incentive spirometry and deep breathing exercises",
            "urgency": "High",
            "details":
                "Perform incentive spirometry 10 times every hour while awake and deep breathing exercises to prevent atelectasis and pneumonia."
          },
          {
            "id": 3,
            "title": "Follow-up Imaging",
            "description": "Repeat chest X-ray in 2 weeks",
            "urgency": "Medium",
            "details":
                "Follow-up imaging to assess healing and ensure no development of delayed complications such as pneumothorax or hemothorax."
          }
        ],
        "modelUrl": "https://example.com/models/rib_fracture_3d.glb",
        "originalImageUrl":
            "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
        "annotatedImageUrl":
            "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
        "fracturePoints": [
          {"x": 0.35, "y": 0.42, "severity": "Moderate"},
          {"x": 0.38, "y": 0.48, "severity": "Mild"},
          {"x": 0.41, "y": 0.54, "severity": "Mild"}
        ]
      },
      {
        "id": 4,
        "patientInfo": {
          "name": "Sarah Johnson",
          "age": 34,
          "gender": "Female",
          "patientId": "P-40215"
        },
        "scanInfo": {
          "scanDate": DateTime.now().subtract(const Duration(days: 3)),
          "scanType": "X-Ray",
          "bodyRegion": "Left Hand",
          "technician": "Dr. James Wilson"
        },
        "findings": [
          {
            "id": 1,
            "location": "5th Metacarpal",
            "description": "Boxer's fracture of the 5th metacarpal neck",
            "severity": "Moderate",
            "confidence": 0.93,
            "details":
                "Angulated fracture of the 5th metacarpal neck with approximately 40° of volar angulation. No rotational deformity noted."
          }
        ],
        "recommendations": [
          {
            "id": 1,
            "title": "Closed Reduction",
            "description":
                "Consider closed reduction if angulation exceeds 40°",
            "urgency": "Medium",
            "details":
                "While some angulation is acceptable for 5th metacarpal fractures, consider closed reduction if angulation exceeds 40° or if there is any rotational deformity."
          },
          {
            "id": 2,
            "title": "Immobilization",
            "description": "Ulnar gutter splint with MCP joints in flexion",
            "urgency": "High",
            "details":
                "Apply ulnar gutter splint with MCP joints in 70-90° of flexion and IP joints extended for 3-4 weeks."
          },
          {
            "id": 3,
            "title": "Rehabilitation",
            "description": "Early range of motion exercises after 2-3 weeks",
            "urgency": "Medium",
            "details":
                "Begin gentle range of motion exercises after 2-3 weeks to prevent stiffness, followed by progressive strengthening exercises."
          }
        ],
        "modelUrl": "https://example.com/models/metacarpal_fracture_3d.glb",
        "originalImageUrl":
            "https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop",
        "annotatedImageUrl":
            "https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop",
        "fracturePoints": [
          {"x": 0.68, "y": 0.55, "severity": "Moderate"}
        ]
      }
    ];

    // Return default first result if no ID provided
    if (id == null) {
      return mockResults.first;
    }

    // Find result by ID
    final result = mockResults.firstWhere(
      (result) => result["id"] == id,
      orElse: () => mockResults.first,
    );

    return result;
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMM d, yyyy • h:mm a').format(date);
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'severe':
        return AppTheme.error600;
      case 'moderate':
        return AppTheme.warning500;
      case 'mild':
        return AppTheme.info600;
      default:
        return AppTheme.neutral600;
    }
  }

  void _shareResults() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing results...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _downloadReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading PDF report...'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _saveToPatientRecord() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved to patient record'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _navigateTo3DView() {
    Navigator.pushNamed(context, '/3d-interaction-screen',
        arguments: _resultData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analysis Results',
            style: AppTheme.lightTheme.textTheme.titleLarge
                ?.copyWith(color: Colors.white)),
        leading: IconButton(
          icon: const CustomIconWidget(
              iconName: 'arrow_back', color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const CustomIconWidget(iconName: 'home', color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/home-screen'),
            tooltip: 'Home',
          ),
          IconButton(
            icon: const CustomIconWidget(
                iconName: 'history', color: Colors.white),
            onPressed: () =>
                Navigator.pushNamed(context, '/history-gallery-screen'),
            tooltip: 'History',
          ),
        ],
      ),
      body: _isLoading ? _buildLoadingView() : _buildResultsView(),
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppTheme.primary600,
          ),
          SizedBox(height: 16),
          Text(
            'Loading analysis results...',
            style: AppTheme.lightTheme.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  Widget _buildResultsView() {
    if (_resultData == null) {
      return Center(
        child: Text(
          'No result data found',
          style: AppTheme.lightTheme.textTheme.bodyLarge,
        ),
      );
    }

    final patientInfo = _resultData!['patientInfo'];
    final scanInfo = _resultData!['scanInfo'];
    final findings = _resultData!['findings'] as List<dynamic>;
    final recommendations = _resultData!['recommendations'] as List<dynamic>;

    return Column(
      children: [
        // Tab bar
        Container(
          color: AppTheme.lightTheme.colorScheme.surface,
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(
                icon: CustomIconWidget(
                    iconName: 'view_in_ar', color: AppTheme.primary700),
                text: '3D Model',
              ),
              Tab(
                icon: CustomIconWidget(
                    iconName: 'image', color: AppTheme.primary700),
                text: 'X-Ray',
              ),
              Tab(
                icon: CustomIconWidget(
                    iconName: 'description', color: AppTheme.primary700),
                text: 'Report',
              ),
            ],
            labelColor: AppTheme.primary700,
            unselectedLabelColor: AppTheme.neutral600,
            indicatorColor: AppTheme.primary600,
          ),
        ),

        // Tab content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // 3D Model View
              TabContentWidget(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 3D Model Viewer
                      BoneModelViewerWidget(
                        modelUrl: _resultData!['modelUrl'],
                        fracturePoints: _resultData!['fracturePoints'],
                        onFullScreenPressed: _navigateTo3DView,
                      ),

                      // Patient & Scan Info
                      _buildPatientInfoCard(patientInfo, scanInfo),

                      // Findings Section
                      _buildSectionHeader(
                          'Findings', findings.length.toString()),
                      ...findings
                          .map((finding) => FindingCardWidget(
                                finding: finding,
                                severityColor:
                                    _getSeverityColor(finding['severity']),
                              ))
                          .toList(),

                      // Recommendations Section
                      _buildSectionHeader(
                          'Recommendations', recommendations.length.toString()),
                      ...recommendations
                          .map((recommendation) => RecommendationCardWidget(
                                recommendation: recommendation,
                              ))
                          .toList(),

                      SizedBox(height: 80), // Space for bottom buttons
                    ],
                  ),
                ),
              ),

              // X-Ray View
              TabContentWidget(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Original and Annotated X-Ray Images
                      Container(
                        height: 50.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppTheme.neutral900,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: CustomImageWidget(
                                imageUrl: _resultData!['annotatedImageUrl'],
                                fit: BoxFit.contain,
                              ),
                            ),
                            // Fracture point indicators
                            ..._buildFractureIndicators(
                                _resultData!['fracturePoints']),

                            // Zoom and rotate controls
                            Positioned(
                              bottom: 16,
                              right: 16,
                              child: Row(
                                children: [
                                  _buildControlButton('zoom_in'),
                                  SizedBox(width: 8),
                                  _buildControlButton('zoom_out'),
                                  SizedBox(width: 8),
                                  _buildControlButton('rotate_right'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16),

                      // Patient & Scan Info
                      _buildPatientInfoCard(patientInfo, scanInfo),

                      // Findings Section
                      _buildSectionHeader(
                          'Findings', findings.length.toString()),
                      ...findings
                          .map((finding) => FindingCardWidget(
                                finding: finding,
                                severityColor:
                                    _getSeverityColor(finding['severity']),
                              ))
                          .toList(),

                      SizedBox(height: 80), // Space for bottom buttons
                    ],
                  ),
                ),
              ),

              // Report View
              TabContentWidget(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Report Header
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'Bone Fracture Analysis Report',
                              style:
                                  AppTheme.lightTheme.textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8),
                            Text(
                              _formatDate(scanInfo['scanDate']),
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.neutral600,
                              ),
                            ),
                            SizedBox(height: 24),
                          ],
                        ),
                      ),

                      // Patient Information
                      _buildReportSection(
                        'Patient Information',
                        [
                          _buildReportRow('Name', patientInfo['name']),
                          _buildReportRow('Age', '${patientInfo['age']} years'),
                          _buildReportRow('Gender', patientInfo['gender']),
                          _buildReportRow(
                              'Patient ID', patientInfo['patientId']),
                        ],
                      ),

                      // Scan Information
                      _buildReportSection(
                        'Scan Information',
                        [
                          _buildReportRow(
                              'Date & Time', _formatDate(scanInfo['scanDate'])),
                          _buildReportRow('Scan Type', scanInfo['scanType']),
                          _buildReportRow(
                              'Body Region', scanInfo['bodyRegion']),
                          _buildReportRow('Technician', scanInfo['technician']),
                        ],
                      ),

                      // Findings
                      _buildReportSection(
                        'Findings',
                        findings
                            .map((finding) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SeverityIndicatorWidget(
                                          severity: finding['severity'],
                                          size: 12,
                                        ),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            finding['location'],
                                            style: AppTheme.lightTheme.textTheme
                                                .titleMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      finding['description'],
                                      style: AppTheme
                                          .lightTheme.textTheme.bodyMedium,
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      finding['details'],
                                      style: AppTheme
                                          .lightTheme.textTheme.bodySmall,
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Confidence: ${(finding['confidence'] * 100).toStringAsFixed(1)}%',
                                      style: AppTheme
                                          .lightTheme.textTheme.bodySmall
                                          ?.copyWith(
                                        fontStyle: FontStyle.italic,
                                        color: AppTheme.neutral600,
                                      ),
                                    ),
                                    if (finding != findings.last)
                                      Divider(height: 24),
                                  ],
                                ))
                            .toList(),
                      ),

                      // Recommendations
                      _buildReportSection(
                        'Recommendations',
                        [
                          Text(
                            'DISCLAIMER: The following recommendations are for informational purposes only and do not constitute medical advice. Please consult with a qualified healthcare professional for proper diagnosis and treatment.',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppTheme.neutral600,
                            ),
                          ),
                          SizedBox(height: 16),
                          ...recommendations
                              .map((recommendation) => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: recommendation[
                                                          'urgency'] ==
                                                      'High'
                                                  ? AppTheme.error100
                                                  : recommendation['urgency'] ==
                                                          'Medium'
                                                      ? AppTheme.warning100
                                                      : AppTheme.info100,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              recommendation['urgency'],
                                              style: AppTheme.lightTheme
                                                  .textTheme.labelSmall
                                                  ?.copyWith(
                                                color: recommendation[
                                                            'urgency'] ==
                                                        'High'
                                                    ? AppTheme.error600
                                                    : recommendation[
                                                                'urgency'] ==
                                                            'Medium'
                                                        ? AppTheme.warning500
                                                        : AppTheme.info600,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              recommendation['title'],
                                              style: AppTheme.lightTheme
                                                  .textTheme.titleMedium,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        recommendation['description'],
                                        style: AppTheme
                                            .lightTheme.textTheme.bodyMedium,
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        recommendation['details'],
                                        style: AppTheme
                                            .lightTheme.textTheme.bodySmall,
                                      ),
                                      if (recommendation !=
                                          recommendations.last)
                                        Divider(height: 24),
                                    ],
                                  ))
                              .toList(),
                        ],
                      ),

                      SizedBox(height: 80), // Space for bottom buttons
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
persistentFooterButtons: [
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.shadowColor.withAlpha(26),
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ActionButtonWidget(
                icon: 'share',
                label: 'Share',
                onPressed: _shareResults,
              ),
              ActionButtonWidget(
                icon: 'download',
                label: 'Download',
                onPressed: _downloadReport,
              ),
              ActionButtonWidget(
                icon: 'save',
                label: 'Save',
                onPressed: _saveToPatientRecord,
              ),
            ],
          ),
        ),
],
    );
  }

  Widget _buildSectionHeader(String title, String count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Row(
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          SizedBox(width: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.primary100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count,
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: AppTheme.primary700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientInfoCard(
      Map<String, dynamic> patientInfo, Map<String, dynamic> scanInfo) {
    return Card(
      margin: EdgeInsets.all(16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primary100,
                  radius: 24,
                  child: Text(
                    patientInfo['name'].substring(0, 1),
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.primary700,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patientInfo['name'],
                        style: AppTheme.lightTheme.textTheme.titleMedium,
                      ),
                      Text(
                        '${patientInfo['age']} years • ${patientInfo['gender']} • ID: ${patientInfo['patientId']}',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.neutral600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Scan Date',
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.neutral600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _formatDate(scanInfo['scanDate']),
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Body Region',
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.neutral600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        scanInfo['bodyRegion'],
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Scan Type',
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.neutral600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        scanInfo['scanType'],
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Technician',
                        style:
                            AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                          color: AppTheme.neutral600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        scanInfo['technician'],
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFractureIndicators(List<dynamic> fracturePoints) {
    return fracturePoints.map((point) {
      final double x = point['x'] as double;
      final double y = point['y'] as double;
      final String severity = point['severity'] as String;
      final Color color = _getSeverityColor(severity);

      return Positioned(
        left: x * 100.w,
        top: y * 50.h,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.8, end: 1.2),
          duration: Duration(seconds: 1),
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: color.withAlpha(77),
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
                child: Center(
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            );
          },
          onEnd: () {
            setState(() {});
          },
        ),
      );
    }).toList();
  }

  Widget _buildControlButton(String iconName) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.neutral800.withAlpha(179),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: CustomIconWidget(
          iconName: iconName,
          color: Colors.white,
        ),
        onPressed: () {},
        tooltip: iconName.replaceAll('_', ' ').toUpperCase(),
      ),
    );
  }

  Widget _buildReportSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          color: AppTheme.neutral100,
          child: Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              color: AppTheme.primary700,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildReportRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label + ':',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
