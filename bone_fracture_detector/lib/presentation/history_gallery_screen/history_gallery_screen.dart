import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/date_range_filter_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/gallery_grid_item_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/sort_dropdown_widget.dart';

class HistoryGalleryScreen extends StatefulWidget {
  const HistoryGalleryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryGalleryScreen> createState() => _HistoryGalleryScreenState();
}

class _HistoryGalleryScreenState extends State<HistoryGalleryScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isMultiSelectMode = false;
  String _searchQuery = '';
  String _sortOption = 'Date (Newest)';
  DateTime? _startDate;
  DateTime? _endDate;
  List<int> _selectedItems = [];

  // Mock data for gallery items
  final List<Map<String, dynamic>> _galleryItems = [
    {
      "id": 1,
      "imageUrl":
          "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1530497610245-94d3c16cda28?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 2)),
      "bodyRegion": "Left Arm",
      "result": "Fracture Detected",
      "severity": "Moderate",
      "notes": "Distal radius fracture, recommend cast for 6 weeks",
    },
    {
      "id": 2,
      "imageUrl":
          "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1582560475093-ba66accbc7f0?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 5)),
      "bodyRegion": "Right Leg",
      "result": "No Fracture",
      "severity": "None",
      "notes": "Minor contusion, recommend rest and ice",
    },
    {
      "id": 3,
      "imageUrl":
          "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1579684385127-1ef15d508118?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 7)),
      "bodyRegion": "Chest",
      "result": "Fracture Detected",
      "severity": "Severe",
      "notes": "Multiple rib fractures, immediate attention required",
    },
    {
      "id": 4,
      "imageUrl":
          "https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1559757175-7cb036e0d465?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 10)),
      "bodyRegion": "Skull",
      "result": "No Fracture",
      "severity": "None",
      "notes": "Clear scan, no abnormalities detected",
    },
    {
      "id": 5,
      "imageUrl":
          "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 12)),
      "bodyRegion": "Left Hand",
      "result": "Fracture Detected",
      "severity": "Mild",
      "notes": "Hairline fracture on metacarpal, splint recommended",
    },
    {
      "id": 6,
      "imageUrl":
          "https://images.unsplash.com/photo-1559757152-0ce5c515b610?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1559757152-0ce5c515b610?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 15)),
      "bodyRegion": "Spine",
      "result": "No Fracture",
      "severity": "None",
      "notes": "Normal vertebral alignment, no fractures observed",
    },
    {
      "id": 7,
      "imageUrl":
          "https://images.unsplash.com/photo-1583468982228-19f19164aee2?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1583468982228-19f19164aee2?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 18)),
      "bodyRegion": "Right Ankle",
      "result": "Fracture Detected",
      "severity": "Moderate",
      "notes": "Lateral malleolus fracture, orthopedic referral needed",
    },
    {
      "id": 8,
      "imageUrl":
          "https://images.unsplash.com/photo-1559757148-7a21d893d4e4?q=80&w=1000&auto=format&fit=crop",
      "thumbnailUrl":
          "https://images.unsplash.com/photo-1559757148-7a21d893d4e4?q=80&w=1000&auto=format&fit=crop",
      "captureDate": DateTime.now().subtract(const Duration(days: 21)),
      "bodyRegion": "Pelvis",
      "result": "No Fracture",
      "severity": "None",
      "notes": "Normal pelvic structure, no abnormalities",
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    return _galleryItems.where((item) {
      // Apply search filter
      final matchesSearch = _searchQuery.isEmpty ||
          item["bodyRegion"]
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          item["result"].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item["notes"].toLowerCase().contains(_searchQuery.toLowerCase());

      // Apply date range filter
      final matchesDateRange =
          (_startDate == null || item["captureDate"].isAfter(_startDate!)) &&
              (_endDate == null ||
                  item["captureDate"]
                      .isBefore(_endDate!.add(const Duration(days: 1))));

      return matchesSearch && matchesDateRange;
    }).toList()
      ..sort((a, b) {
        // Apply sorting
        switch (_sortOption) {
          case 'Date (Newest)':
            return b["captureDate"].compareTo(a["captureDate"]);
          case 'Date (Oldest)':
            return a["captureDate"].compareTo(b["captureDate"]);
          case 'Severity (High to Low)':
            final severityOrder = {
              'Severe': 3,
              'Moderate': 2,
              'Mild': 1,
              'None': 0
            };
            return severityOrder[b["severity"]]!
                .compareTo(severityOrder[a["severity"]]!);
          case 'Body Region':
            return a["bodyRegion"].compareTo(b["bodyRegion"]);
          default:
            return b["captureDate"].compareTo(a["captureDate"]);
        }
      });
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Implement lazy loading logic here if needed
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // Load more items
    }
  }

  void _toggleMultiSelectMode() {
    setState(() {
      _isMultiSelectMode = !_isMultiSelectMode;
      if (!_isMultiSelectMode) {
        _selectedItems.clear();
      }
    });
  }

  void _toggleItemSelection(int id) {
    setState(() {
      if (_selectedItems.contains(id)) {
        _selectedItems.remove(id);
      } else {
        _selectedItems.add(id);
      }

      if (_selectedItems.isEmpty && _isMultiSelectMode) {
        _isMultiSelectMode = false;
      }
    });
  }

  void _onItemTap(int id) {
    if (_isMultiSelectMode) {
      _toggleItemSelection(id);
    } else {
      // Navigate to results screen
      Navigator.pushNamed(context, '/results-screen', arguments: id);
    }
  }

  void _onItemLongPress(int id) {
    if (!_isMultiSelectMode) {
      setState(() {
        _isMultiSelectMode = true;
        _selectedItems.add(id);
      });
    }
  }

  void _deleteSelectedItems() {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Selected Items',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Text(
          'Are you sure you want to delete ${_selectedItems.length} selected item(s)? This action cannot be undone.',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                )),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error600,
            ),
            onPressed: () {
              setState(() {
                _galleryItems
                    .removeWhere((item) => _selectedItems.contains(item["id"]));
                _selectedItems.clear();
                _isMultiSelectMode = false;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Items deleted successfully')),
              );
            },
            child: Text('Delete',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                )),
          ),
        ],
      ),
    );
  }

  void _exportSelectedItems() {
    // Show export options dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Export Options',
            style: AppTheme.lightTheme.textTheme.titleMedium),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const CustomIconWidget(
                  iconName: 'picture_as_pdf', color: AppTheme.primary700),
              title: Text('Export as PDF',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          'Exporting ${_selectedItems.length} items as PDF...')),
                );
                setState(() {
                  _isMultiSelectMode = false;
                  _selectedItems.clear();
                });
              },
            ),
            ListTile(
              leading: const CustomIconWidget(
                  iconName: 'image', color: AppTheme.primary700),
              title: Text('Export as Images',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content:
                          Text('Exporting ${_selectedItems.length} images...')),
                );
                setState(() {
                  _isMultiSelectMode = false;
                  _selectedItems.clear();
                });
              },
            ),
            ListTile(
              leading: const CustomIconWidget(
                  iconName: 'description', color: AppTheme.primary700),
              title: Text('Export Report',
                  style: AppTheme.lightTheme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          'Generating report for ${_selectedItems.length} items...')),
                );
                setState(() {
                  _isMultiSelectMode = false;
                  _selectedItems.clear();
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel',
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                )),
          ),
        ],
      ),
    );
  }

  void _updateSearchQuery(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _updateSortOption(String option) {
    setState(() {
      _sortOption = option;
    });
  }

  void _updateDateRange(DateTime? start, DateTime? end) {
    setState(() {
      _startDate = start;
      _endDate = end;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredItems;
    final bool isEmpty = items.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: _isMultiSelectMode
            ? Text('${_selectedItems.length} selected',
                style: AppTheme.lightTheme.textTheme.titleLarge
                    ?.copyWith(color: Colors.white))
            : Text('X-Ray History',
                style: AppTheme.lightTheme.textTheme.titleLarge
                    ?.copyWith(color: Colors.white)),
        actions: _isMultiSelectMode
            ? [
                IconButton(
                  icon: const CustomIconWidget(
                      iconName: 'share', color: Colors.white),
                  onPressed:
                      _selectedItems.isNotEmpty ? _exportSelectedItems : null,
                  tooltip: 'Export',
                ),
                IconButton(
                  icon: const CustomIconWidget(
                      iconName: 'delete', color: Colors.white),
                  onPressed:
                      _selectedItems.isNotEmpty ? _deleteSelectedItems : null,
                  tooltip: 'Delete',
                ),
                IconButton(
                  icon: const CustomIconWidget(
                      iconName: 'close', color: Colors.white),
                  onPressed: _toggleMultiSelectMode,
                  tooltip: 'Cancel',
                ),
              ]
            : [
                IconButton(
                  icon: const CustomIconWidget(
                      iconName: 'home', color: Colors.white),
                  onPressed: () => Navigator.pushNamed(context, '/home-screen'),
                  tooltip: 'Home',
                ),
              ],
      ),
      body: Column(
        children: [
          // Search and filter section
          if (!_isMultiSelectMode) ...[
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SearchBarWidget(
                    onSearch: _updateSearchQuery,
                    initialValue: _searchQuery,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: DateRangeFilterWidget(
                          onDateRangeSelected: _updateDateRange,
                          startDate: _startDate,
                          endDate: _endDate,
                        ),
                      ),
                      const SizedBox(width: 16),
                      SortDropdownWidget(
                        currentValue: _sortOption,
                        onChanged: _updateSortOption,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],

          // Gallery content
          Expanded(
            child: isEmpty
                ? EmptyStateWidget(
                    onCapture: () =>
                        Navigator.pushNamed(context, '/camera-capture-screen'))
                : GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:
                          MediaQuery.of(context).size.width > 600 ? 3 : 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final bool isSelected =
                          _selectedItems.contains(item["id"]);

                      return GalleryGridItemWidget(
                        id: item["id"],
                        imageUrl: item["thumbnailUrl"],
                        captureDate: item["captureDate"],
                        bodyRegion: item["bodyRegion"],
                        result: item["result"],
                        severity: item["severity"],
                        isSelected: isSelected,
                        isMultiSelectMode: _isMultiSelectMode,
                        onTap: () => _onItemTap(item["id"]),
                        onLongPress: () => _onItemLongPress(item["id"]),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: !_isMultiSelectMode
          ? FloatingActionButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/camera-capture-screen'),
              backgroundColor: AppTheme.primary700,
              child: const CustomIconWidget(
                  iconName: 'camera_alt', color: Colors.white),
            )
          : null,
    );
  }
}
