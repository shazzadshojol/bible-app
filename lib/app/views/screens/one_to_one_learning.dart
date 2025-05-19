import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:bible_app/app/views/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

class OneOnOneLearningPage extends StatefulWidget {
  final bool showBackButton;

  const OneOnOneLearningPage({super.key, this.showBackButton = true});

  @override
  State<OneOnOneLearningPage> createState() => _OneOnOneLearningPageState();
}

class _OneOnOneLearningPageState extends State<OneOnOneLearningPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> availableMentors = [
    {
      'name': 'Pastor David',
      'specialization': 'Old Testament',
      'rating': 4.9,
      'reviews': 126,
      'image': 'assets/images/mentor1.png',
      // Replace with actual asset or use Icon
      'color': AppColors.oldTestament,
      'availability': 'Available today',
    },
    {
      'name': 'Teacher Sarah',
      'specialization': 'New Testament',
      'rating': 4.8,
      'reviews': 98,
      'image': 'assets/images/mentor2.png',
      'color': AppColors.newTestament,
      'availability': 'Available tomorrow',
    },
    {
      'name': 'Elder Mark',
      'specialization': 'Proverbs & Wisdom',
      'rating': 4.7,
      'reviews': 85,
      'image': 'assets/images/mentor3.png',
      'color': AppColors.proverbs,
      'availability': 'Available today',
    },
    {
      'name': 'Sister Rachel',
      'specialization': 'Life of Paul',
      'rating': 4.9,
      'reviews': 112,
      'image': 'assets/images/mentor4.png',
      'color': AppColors.primary,
      'availability': 'Available tomorrow',
    },
  ];

  List<Map<String, dynamic>> scheduledSessions = [
    {
      'mentor': 'Pastor David',
      'topic': 'Creation Story',
      'date': 'Today, 3:00 PM',
      'duration': '45 min',
      'status': 'upcoming',
      'color': AppColors.oldTestament,
      'countdown': '01:24:36',
    },
    {
      'mentor': 'Teacher Sarah',
      'topic': 'Sermon on the Mount',
      'date': 'May 22, 10:30 AM',
      'duration': '60 min',
      'status': 'upcoming',
      'color': AppColors.newTestament,
      'countdown': '3d 02:45:12',
    },
  ];

  List<Map<String, dynamic>> pastSessions = [
    {
      'mentor': 'Elder Mark',
      'topic': 'Wisdom from Proverbs',
      'date': 'May 15, 2:00 PM',
      'duration': '45 min',
      'status': 'completed',
      'color': AppColors.proverbs,
      'recording': true,
    },
    {
      'mentor': 'Pastor David',
      'topic': 'Noah\'s Ark',
      'date': 'May 10, 4:00 PM',
      'duration': '60 min',
      'status': 'completed',
      'color': AppColors.oldTestament,
      'recording': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
          title: '1-on-1 Learning',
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
            // Introduction Card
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
                          Colors.white.withAlpha(77),
                          AppColors.secondary,
                        ),
                        Color.alphaBlend(
                          Colors.white.withAlpha(153),
                          AppColors.secondary,
                        ),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Personalized Bible Learning',
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Connect one-on-one with experienced Bible teachers for personalized guidance and deeper understanding.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Navigate to request session screen
                          print('Request session tapped');
                        },
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text('Request New Session'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.secondary,
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                        ),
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
                    child: Tab(text: 'Mentors'),
                  ),
                  Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Tab(text: 'My Sessions'),
                  ),
                ],
              ),
            ),

            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Mentors Tab
                  _buildMentorsTab(context, isSmallScreen),

                  // My Sessions Tab
                  _buildMySessionsTab(context, isSmallScreen),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMentorsTab(BuildContext context, bool isSmallScreen) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Search and filter
        _buildSearchFilterBar(context),
        const SizedBox(height: 16),

        // Featured mentors
        Text(
          'Featured Mentors',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: isSmallScreen ? 0.65 : 0.7,
            // Updated ratio to accommodate content
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
          ),
          itemCount: availableMentors.length,
          itemBuilder: (context, index) {
            return _buildMentorCard(context, availableMentors[index]);
          },
        ),
      ],
    );
  }

  Widget _buildMySessionsTab(BuildContext context, bool isSmallScreen) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Upcoming sessions
        Text(
          'Upcoming Sessions',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),

        if (scheduledSessions.isNotEmpty)
          ...scheduledSessions
              .map(
                (session) => Column(
                  children: [
                    _buildSessionCard(context, session, isSmallScreen),
                    const SizedBox(height: 12),
                  ],
                ),
              )
              .toList()
        else
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 48,
                      color: AppColors.textSecondary.withOpacity(0.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No upcoming sessions',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Schedule Session'),
                    ),
                  ],
                ),
              ),
            ),
          ),

        const SizedBox(height: 24),

        // Past sessions
        Text(
          'Past Sessions',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),

        if (pastSessions.isNotEmpty)
          ...pastSessions
              .map(
                (session) => Column(
                  children: [
                    _buildSessionCard(context, session, isSmallScreen),
                    const SizedBox(height: 12),
                  ],
                ),
              )
              .toList()
        else
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Text(
                  'No past sessions',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchFilterBar(BuildContext context) {
    return Row(
      children: [
        // Search box
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by topic or mentor name',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Filter button
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.filter_list, color: AppColors.textSecondary),
            onPressed: () {
              // Show filter options
              print('Filter tapped');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMentorCard(BuildContext context, Map<String, dynamic> mentor) {
    final textTheme = Theme.of(context).textTheme;
    final Color mentorColor = mentor['color'] as Color;

    return GestureDetector(
      onTap: () {
        // Navigate to mentor details/booking
        print('Mentor ${mentor['name']} tapped');
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Add this to prevent expansion
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Mentor Avatar - Reduced size
              Container(
                padding: const EdgeInsets.all(2), // Reduced padding
                decoration: BoxDecoration(
                  color: mentorColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: 32, // Reduced from 40
                  backgroundColor: mentorColor.withOpacity(0.2),
                  child: Icon(
                    Icons.person,
                    color: mentorColor,
                    size: 32, // Reduced from 40
                  ),
                  // Use actual image when available
                  // backgroundImage: AssetImage(mentor['image']),
                ),
              ),
              const SizedBox(height: 8), // Reduced from 12
              // Mentor Name
              Text(
                mentor['name'],
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 16, // Reduced from 18
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),

              // Specialization
              Text(
                mentor['specialization'],
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 12, // Reduced size
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4), // Reduced from 6
              // Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // Ensure row doesn't expand
                children: [
                  Icon(Icons.star, size: 14, color: AppColors.accent),
                  // Reduced size
                  const SizedBox(width: 2),
                  // Reduced spacing
                  Text(
                    '${mentor['rating']} (${mentor['reviews']})',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                    ), // Smaller text
                  ),
                ],
              ),
              const SizedBox(height: 6), // Reduced from 10
              // Availability tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                // Reduced padding
                decoration: BoxDecoration(
                  color:
                      mentor['availability'].contains('today')
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10), // Smaller radius
                ),
                child: Text(
                  mentor['availability'],
                  style: textTheme.bodySmall?.copyWith(
                    color:
                        mentor['availability'].contains('today')
                            ? AppColors.success
                            : AppColors.accent,
                    fontWeight: FontWeight.w500,
                    fontSize: 10, // Smaller text
                  ),
                ),
              ),
              const SizedBox(height: 6), // Reduced from 10
              // Book button - Smaller
              SizedBox(
                height: 32, // Fixed height
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to booking page
                    print('Book session with ${mentor['name']} tapped');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mentorColor,
                    minimumSize: const Size(double.infinity, 32),
                    padding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 8,
                    ),
                  ),
                  child: Text(
                    'Book Session',
                    style: textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 12, // Smaller text
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSessionCard(
    BuildContext context,
    Map<String, dynamic> session,
    bool isSmallScreen,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final Color sessionColor = session['color'] as Color;
    final bool isUpcoming = session['status'] == 'upcoming';

    return Card(
      elevation: isUpcoming ? 3 : 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isUpcoming
                  ? Color.alphaBlend(
                    Colors.white.withOpacity(0.9),
                    sessionColor.withOpacity(0.1),
                  )
                  : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border:
              isUpcoming
                  ? Border.all(color: sessionColor.withOpacity(0.3), width: 1.5)
                  : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Topic indicator
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: sessionColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isUpcoming ? Icons.videocam : Icons.history,
                    color: sessionColor,
                  ),
                ),
                const SizedBox(width: 12),

                // Session details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session['topic'],
                        style: textTheme.headlineSmall?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'with ${session['mentor']}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            session['date'],
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            session['duration'],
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

            const SizedBox(height: 16),

            if (isUpcoming) ...[
              // Countdown for upcoming session
              Row(
                children: [
                  const Icon(Icons.timer, size: 16, color: Color(0xFFFF8A65)),
                  const SizedBox(width: 8),
                  Text('Starts in: ', style: textTheme.bodyMedium),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF8A65),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      session['countdown'],
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Fixed button size with width constraints
                  SizedBox(
                    height: 36,
                    width: 80, // Give a fixed width
                    child: ElevatedButton(
                      onPressed: () {
                        // Join session
                        print('Join session tapped');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: sessionColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 0,
                        ),
                      ),
                      child: Text(
                        'Join',
                        style: textTheme.labelMedium?.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ] else ...[
              // Action buttons for past sessions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (session['recording'] == true)
                    SizedBox(
                      height: 32,
                      child: TextButton.icon(
                        onPressed: () {
                          // View recording
                          print('View recording tapped');
                        },
                        icon: const Icon(Icons.play_circle_outline, size: 16),
                        label: const Text('Watch Recording'),
                        style: TextButton.styleFrom(
                          foregroundColor: sessionColor,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                      ),
                    )
                  else
                    SizedBox(
                      height: 32,
                      child: TextButton.icon(
                        onPressed: () {
                          // View notes
                          print('View notes tapped');
                        },
                        icon: const Icon(Icons.note_alt_outlined, size: 16),
                        label: const Text('View Notes'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 32,
                    child: TextButton.icon(
                      onPressed: () {
                        // Book again
                        print('Book again tapped');
                      },
                      icon: const Icon(Icons.refresh, size: 16),
                      label: const Text('Book Again'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
