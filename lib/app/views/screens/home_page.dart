import 'package:bible_app/app/routes/app_pages.dart';
import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/theme/text_theme.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:bible_app/app/views/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppCustomBar(
          title: 'YVU Bible Fun',
          showBackButton: false,
          showProfileIcon: true,
          showNotificationIcon: true,
          horizontalPadding: 16.00,
          onProfilePressed: () {
            print('Profile tapped');
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Next Class Card
                _buildNextClassCard(context, isSmallScreen),
                const SizedBox(height: 20),

                // Daily Verse Card
                _buildDailyVerseCard(context),
                const SizedBox(height: 24),

                // Quick Access Buttons
                _buildQuickAccessButtons(context, isSmallScreen),

                const SizedBox(height: 24),

                // Bible Topics Grid
                _buildBibleTopicsGrid(context, isSmallScreen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNextClassCard(BuildContext context, bool isSmallScreen) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD), // Light blue background
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Next Class',
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Jonah and the Big Fish',
                    style: textTheme.displaySmall,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Apr 15, 9:00 AM',
                    style: textTheme.bodyLarge?.copyWith(color: Colors.black87),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Timer pill
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 10 : 16,
                vertical: isSmallScreen ? 8 : 12,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFF8A65), // Orange color from mockup
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                '01:24:36',
                style: textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontSize: isSmallScreen ? 16 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyVerseCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8E1), // Light amber background
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Verse',
              style: textTheme.headlineMedium,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              'PSALM 119:105 KJV',
              style: AppTextTheme.verseReferenceStyle,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Text(
              'Thy word is a lamp unto my feet, and a light unto my path.',
              style: AppTextTheme.verseStyle,
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            Text(
              "Yahweh's guidance illuminates our way.",
              style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAccessButtons(BuildContext context, bool isSmallScreen) {
    final buttonSize = isSmallScreen ? 65.0 : 75.0;
    final iconSize = isSmallScreen ? 24.0 : 30.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildQuickAccessButton(
          context: context,
          icon: Icons.menu_book,
          label: 'Classes',
          color: const Color(0xFFFFD54F),
          // Amber
          onTap: () {
            Get.toNamed(
              AppRoutes.classDetailsScreen,
              arguments: {'showBackButton': true},
            );
          },
          size: buttonSize,
          iconSize: iconSize,
        ),
        _buildQuickAccessButton(
          context: context,
          icon: Icons.upload_file,
          label: 'Upload',
          color: const Color(0xFF81C784),
          // Green
          onTap: () {
            Get.toNamed(
              AppRoutes.projectUplodeScreen,
              arguments: {'showBackButton': true},
            );
          },
          size: buttonSize,
          iconSize: iconSize,
        ),
        _buildQuickAccessButton(
          context: context,
          icon: Icons.people,
          label: '1-on-1',
          color: const Color(0xFFFF8A65),
          // Orange
          onTap: () {
            Get.toNamed(AppRoutes.oneOnOneLearningPage);
          },
          size: buttonSize,
          iconSize: iconSize,
        ),
        _buildQuickAccessButton(
          context: context,
          icon: Icons.star,
          label: 'Badges',
          color: const Color(0xFF9575CD),
          // Purple
          onTap: () {
            Get.toNamed(AppRoutes.badgesScreen);
          },
          size: buttonSize,
          iconSize: iconSize,
        ),
      ],
    );
  }

  Widget _buildQuickAccessButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required double size,
    required double iconSize,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size,
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: iconSize),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // Bible Topics Grid Section
  Widget _buildBibleTopicsGrid(BuildContext context, bool isSmallScreen) {
    final textTheme = Theme.of(context).textTheme;
    final childAspectRatio = isSmallScreen ? 1.2 : 1.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bible Topics to Learn',
          style: textTheme.headlineMedium,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: childAspectRatio,
          children: [
            _buildTopicCard(
              context,
              'OT',
              'Old Testament',
              AppColors.oldTestament,
            ),
            _buildTopicCard(
              context,
              'NT',
              'New Testament',
              AppColors.newTestament,
            ),
            _buildTopicCard(context, 'PS', 'Psalms', AppColors.psalms),
            _buildTopicCard(context, 'PR', 'Proverbs', AppColors.proverbs),
            _buildTopicCard(context, 'GS', 'Gospel', AppColors.secondary),
            _buildTopicCard(context, 'LP', 'Life of Paul', AppColors.primary),
          ],
        ),
      ],
    );
  }

  Widget _buildTopicCard(
    BuildContext context,
    String abbreviation,
    String title,
    Color color,
  ) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  abbreviation,
                  style: textTheme.labelMedium?.copyWith(
                    color: color,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
