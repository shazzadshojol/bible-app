import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:bible_app/app/views/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

class ProjectUploadScreen extends StatefulWidget {
  final bool showBackButton;

  const ProjectUploadScreen({super.key, this.showBackButton = false});

  @override
  _ProjectUploadScreenState createState() => _ProjectUploadScreenState();
}

class _ProjectUploadScreenState extends State<ProjectUploadScreen> {
  String _selectedType = 'Photo';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppCustomBar(
          title: 'Upload Project',
          showBackButton: widget.showBackButton,
          showProfileIcon: !widget.showBackButton,
          showNotificationIcon: true,
          horizontalPadding: 16.0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Project Type selector
                Text(
                  'Project Type',
                  style: textTheme.headlineSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildTypeButton('Photo', Icons.photo_camera, textTheme),
                    const SizedBox(width: 10),
                    _buildTypeButton('Video', Icons.videocam, textTheme),
                    const SizedBox(width: 10),
                    _buildTypeButton('Audio', Icons.mic, textTheme),
                  ],
                ),
                const SizedBox(height: 24),

                // Camera preview
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.secondary.withOpacity(0.1),
                          AppColors.primary.withOpacity(0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          size: 48,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Project title
                Text(
                  'Project Title',
                  style: textTheme.headlineSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter project title',
                    ),
                    style: textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 16),

                // Bible Topic dropdown
                Text(
                  'Bible Topic',
                  style: textTheme.headlineSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      value: 'Creation Story',
                      icon: Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.primary,
                      ),
                      style: textTheme.bodyLarge,
                      onChanged: (String? newValue) {},
                      items:
                          <String>[
                            'Creation Story',
                            'Noah\'s Ark',
                            'David and Goliath',
                            'Life of Jesus',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                      dropdownColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Description
                Text(
                  'Description (optional)',
                  style: textTheme.headlineSmall,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Enter project description',
                    ),
                    style: textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 30),

                // Upload button
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'Upload',
                    style: textTheme.labelMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String type, IconData icon, TextTheme textTheme) {
    final bool isSelected = _selectedType == type;
    final backgroundColor = isSelected ? AppColors.primary : Colors.white;
    final textColor = isSelected ? Colors.white : Colors.grey.shade600;

    return Expanded(
      child: Card(
        elevation: isSelected ? 3 : 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: GestureDetector(
          onTap: () {
            setState(() {
              _selectedType = type;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Icon(icon, color: textColor, size: 28),
                const SizedBox(height: 8),
                Text(
                  type,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
