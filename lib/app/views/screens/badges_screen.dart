import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:bible_app/app/views/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

class BadgesScreen extends StatefulWidget {
  final bool showBackButton;

  const BadgesScreen({super.key, this.showBackButton = true});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> earnedBadges = [
    {
      'name': 'Scripture Scholar',
      'description': 'Completed 10 Bible classes',
      'icon': Icons.school,
      'color': AppColors.oldTestament,
      'date': 'May 10, 2025',
      'points': 150,
    },
    {
      'name': 'Prayer Warrior',
      'description': 'Participated in 5 Bible study sessions',
      'icon': Icons.self_improvement,
      'color': AppColors.newTestament,
      'date': 'May 5, 2025',
      'points': 100,
    },
    {
      'name': 'Daily Reader',
      'description': 'Read the Bible 7 days in a row',
      'icon': Icons.menu_book,
      'color': AppColors.primary,
      'date': 'April 28, 2025',
      'points': 75,
    },
  ];

  final List<Map<String, dynamic>> availableBadges = [
    {
      'name': 'Bible Master',
      'description': 'Complete 25 Bible classes',
      'icon': Icons.workspace_premium,
      'color': AppColors.proverbs,
      'progress': 0.4,
      'requirement': '10/25 classes',
      'points': 250,
    },
    {
      'name': 'Community Leader',
      'description': 'Help 10 other students with their studies',
      'icon': Icons.people,
      'color': AppColors.psalms,
      'progress': 0.3,
      'requirement': '3/10 students helped',
      'points': 200,
    },
    {
      'name': 'Scripture Memory',
      'description': 'Memorize 15 Bible verses',
      'icon': Icons.psychology,
      'color': AppColors.secondary,
      'progress': 0.6,
      'requirement': '9/15 verses',
      'points': 150,
    },
    {
      'name': 'Old Testament Expert',
      'description': 'Complete all Old Testament classes',
      'icon': Icons.history_edu,
      'color': AppColors.oldTestament,
      'progress': 0.2,
      'requirement': '4/20 classes',
      'points': 300,
    },
    {
      'name': 'New Testament Expert',
      'description': 'Complete all New Testament classes',
      'icon': Icons.auto_stories,
      'color': AppColors.newTestament,
      'progress': 0.15,
      'requirement': '3/20 classes',
      'points': 300,
    },
  ];

  int totalPoints = 0;
  int level = 0;
  double levelProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Calculate total points
    for (var badge in earnedBadges) {
      totalPoints += badge['points'] as int;
    }

    // Calculate level and progress
    level = totalPoints ~/ 100;
    levelProgress = (totalPoints % 100) / 100;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppCustomBar(
          title: 'Badges & Rewards',
          showBackButton: widget.showBackButton,
          showProfileIcon: !widget.showBackButton,
          showNotificationIcon: true,
          horizontalPadding: 16.00,
          onProfilePressed: () {
            print('Profile tapped');
          },
        ),
        body: Column(
          children: [
            // Level and badges summary card
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.alphaBlend(
                          Colors.white.withAlpha(10),
                          AppColors.accent,
                        ),
                        Color.alphaBlend(
                          Colors.white.withAlpha(80),
                          AppColors.accent,
                        ),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.3),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.shield,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Level $level',
                                    style: textTheme.headlineSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Scripture Defender',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.5),
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '$totalPoints',
                                style: textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Level Progress',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                              Text(
                                '${(levelProgress * 100).toInt()}%',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: levelProgress,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              color: Colors.white,
                              minHeight: 8,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${100 - (levelProgress * 100).toInt()} points to next level',
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            context,
                            'Badges',
                            '${earnedBadges.length}',
                            Icons.stars,
                            Colors.white,
                          ),
                          _buildStatItem(
                            context,
                            'Available',
                            '${availableBadges.length}',
                            Icons.star_border,
                            Colors.white,
                          ),
                          _buildStatItem(
                            context,
                            'Rank',
                            '#42',
                            Icons.leaderboard,
                            Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Tab Bar
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.primary,
                ),
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle: textTheme.labelMedium?.copyWith(fontSize: 16),
                unselectedLabelStyle: textTheme.labelMedium?.copyWith(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
                tabs: const [
                  Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Tab(text: 'Earned'),
                  ),
                  Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Tab(text: 'Available'),
                  ),
                ],
              ),
            ),

            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Earned Badges Tab
                  _buildEarnedBadgesTab(context),

                  // Available Badges Tab
                  _buildAvailableBadgesTab(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: color.withOpacity(0.9)),
        ),
      ],
    );
  }

  Widget _buildEarnedBadgesTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: earnedBadges.length,
      itemBuilder: (context, index) {
        final badge = earnedBadges[index];
        return _buildEarnedBadgeCard(context, badge);
      },
    );
  }

  Widget _buildAvailableBadgesTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: availableBadges.length,
      itemBuilder: (context, index) {
        final badge = availableBadges[index];
        return _buildAvailableBadgeCard(context, badge);
      },
    );
  }

  Widget _buildEarnedBadgeCard(
    BuildContext context,
    Map<String, dynamic> badge,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final Color badgeColor = badge['color'] as Color;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Badge icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: badgeColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                badge['icon'] as IconData,
                color: badgeColor,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),

            // Badge details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          badge['name'] as String,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "+${badge['points']}",
                          style: textTheme.labelMedium?.copyWith(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    badge['description'] as String,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Earned on ${badge['date']}',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableBadgeCard(
    BuildContext context,
    Map<String, dynamic> badge,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final Color badgeColor = badge['color'] as Color;
    final double progress = badge['progress'] as double;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: badgeColor.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Badge icon (gray if locked)
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        badge['icon'] as IconData,
                        color: badgeColor.withOpacity(0.7),
                        size: 30,
                      ),
                      if (progress < 0.3)
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.lock_outline,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Badge details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              badge['name'] as String,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color:
                                    progress < 0.3
                                        ? AppColors.textSecondary
                                        : AppColors.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "+${badge['points']}",
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        badge['description'] as String,
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Progress indicator
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: textTheme.bodyMedium?.copyWith(
                        color: badgeColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.withOpacity(0.2),
                    color: badgeColor,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  badge['requirement'] as String,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
