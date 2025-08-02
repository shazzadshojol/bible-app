// import 'package:bible_app/routes/app_pages.dart';
// import 'package:bible_app/theme/app_colors.dart';
// import 'package:bible_app/views/widgets/app_background.dart';
// import 'package:bible_app/views/widgets/my_app_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class StudentProfile extends StatelessWidget {
//   const StudentProfile({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final textTheme = Theme.of(context).textTheme;
//     final size = MediaQuery.of(context).size;
//     final isSmallScreen = size.width < 360;
//
//     return AppBackground(
//       child: Scaffold(
//         backgroundColor: Colors.transparent,
//         appBar: AppCustomBar(
//           title: 'Profile',
//           showBackButton: false,
//           showProfileIcon: false,
//           showNotificationIcon: false,
//           horizontalPadding: 16.0,
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 // User profile header card with gradient
//                 Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.primary.withOpacity(0.8),
//                           AppColors.secondary.withOpacity(0.8),
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: Column(
//                       children: [
//                         // Profile Image with circular border
//                         Container(
//                           padding: const EdgeInsets.all(4),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                           ),
//                           child: const CircleAvatar(
//                             radius: 50,
//                             backgroundColor: Colors.amber,
//                             child: Icon(
//                               Icons.person,
//                               size: 60,
//                               color: Colors.white,
//                             ),
//                             // Use a real image when available
//                             // backgroundImage: AssetImage('assets/images/user_avatar.png'),
//                           ),
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           'Samuel D.',
//                           style: textTheme.displaySmall?.copyWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 8,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.3),
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.star,
//                                     color: Colors.white,
//                                     size: 18,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     '1200 XP',
//                                     style: textTheme.bodyMedium?.copyWith(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 8,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFCD7F32).withOpacity(0.8),
//                                 // Bronze color
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.emoji_events,
//                                     color: Colors.white,
//                                     size: 18,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Text(
//                                     'Bronze',
//                                     style: textTheme.bodyMedium?.copyWith(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // Personal Info Card
//                 Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFE3F2FD),
//                       // Light blue background like home
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Personal Information',
//                           style: textTheme.headlineSmall,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         const SizedBox(height: 16),
//                         _buildInfoRow(Icons.cake, 'Age', '9 years', textTheme),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           Icons.school,
//                           'Grade',
//                           '4th Grade',
//                           textTheme,
//                         ),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           Icons.groups,
//                           'Class Group',
//                           'Junior',
//                           textTheme,
//                         ),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           Icons.calendar_today,
//                           'Member Since',
//                           'January 2023',
//                           textTheme,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     Get.toNamed(AppRoutes.updateProfileScreen);
//                   },
//                   child: Text('Update Profile'),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // My Badges
//                 Text(
//                   'My Badges',
//                   style: textTheme.headlineMedium,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 16),
//                 Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       // color: const Color(0xFFFFF8E1),
//                       color: const Color(0xFFE3F2FD),
//
//                       // Light amber background like home
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             _buildBadge(
//                               '🕊️',
//                               'Peace Dove',
//                               AppColors.primary,
//                               textTheme,
//                             ),
//                             _buildBadge(
//                               '📜',
//                               'Scripture',
//                               AppColors.secondary,
//                               textTheme,
//                             ),
//                             _buildBadge(
//                               '👑',
//                               'King David',
//                               AppColors.oldTestament,
//                               textTheme,
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 12),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             _buildBadge(
//                               '⭐',
//                               'Star',
//                               AppColors.accent,
//                               textTheme,
//                             ),
//                             _buildBadge(
//                               '🙏',
//                               'Prayer',
//                               AppColors.psalms,
//                               textTheme,
//                             ),
//                             _buildBadge(
//                               '📖',
//                               'Bible Reader',
//                               AppColors.proverbs,
//                               textTheme,
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // My Activities
//                 Text(
//                   'My Activities',
//                   style: textTheme.headlineMedium,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _buildActivityCard(
//                         'Recent Classes',
//                         Icons.class_,
//                         const Color(0xFFFFD54F),
//                         textTheme,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: _buildActivityCard(
//                         'Bible Projects',
//                         Icons.assignment,
//                         const Color(0xFF81C784), // Green
//                         textTheme,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _buildActivityCard(
//                         '1-on-1 Sessions',
//                         Icons.person,
//                         const Color(0xFFFF8A65), // Orange
//                         textTheme,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: _buildActivityCard(
//                         'Achievements',
//                         Icons.emoji_events,
//                         const Color(0xFF9575CD), // Purple
//                         textTheme,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 30),
//
//                 // Logout Button
//                 Card(
//                   elevation: 1,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: ListTile(
//                     leading: const Icon(Icons.logout, color: Colors.redAccent),
//                     title: Text(
//                       'Logout',
//                       style: textTheme.bodyLarge?.copyWith(
//                         color: Colors.redAccent,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     onTap: () {
//                       // Handle logout
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoRow(
//     IconData icon,
//     String label,
//     String value,
//     TextTheme textTheme,
//   ) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(icon, color: AppColors.primary, size: 18),
//         ),
//         const SizedBox(width: 12),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: textTheme.bodySmall?.copyWith(color: Colors.black54),
//             ),
//             Text(
//               value,
//               style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildBadge(
//     String emoji,
//     String title,
//     Color color,
//     TextTheme textTheme,
//   ) {
//     return Column(
//       children: [
//         Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: color.withOpacity(0.3), width: 2),
//           ),
//           child: Center(
//             child: Text(emoji, style: const TextStyle(fontSize: 28)),
//           ),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           title,
//           style: textTheme.bodySmall,
//           textAlign: TextAlign.center,
//           overflow: TextOverflow.ellipsis,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildActivityCard(
//     String title,
//     IconData icon,
//     Color color,
//     TextTheme textTheme,
//   ) {
//     final deeperColor = HSLColor.fromColor(color).withLightness(0.6).toColor();
//     final deeperSecondaryColor =
//         HSLColor.fromColor(color).withLightness(0.35).toColor();
//
//     return Card(
//       elevation: 3,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Container(
//         padding: const EdgeInsets.all(16.0),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [deeperColor, deeperSecondaryColor],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.white.withAlpha(77), // 0.3 opacity ≈ 77/255
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(icon, size: 28, color: Colors.white),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               title,
//               style: textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:bible_app/routes/app_pages.dart';
import 'package:bible_app/theme/app_colors.dart';
import 'package:bible_app/views/controllers/student_profile_controller.dart';
import 'package:bible_app/views/widgets/app_background.dart';
import 'package:bible_app/views/widgets/my_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentProfile extends StatelessWidget {
  const StudentProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    // Initialize controller
    final controller = Get.put(StudentProfileController());

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppCustomBar(
          title: 'Profile',
          showBackButton: false,
          showProfileIcon: false,
          showNotificationIcon: false,
          horizontalPadding: 16.0,
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.hasError.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Error loading profile',
                    style: textTheme.headlineSmall?.copyWith(
                      color: Colors.red[400],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.errorMessage.value,
                    style: textTheme.bodyMedium?.copyWith(
                      color: Colors.red[300],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.refreshProfile(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => controller.refreshProfile(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // User profile header card with gradient
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary.withOpacity(0.8),
                              AppColors.secondary.withOpacity(0.8),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            // Profile Image with circular border
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child:
                                  controller.photoUrl.value.isNotEmpty
                                      ? CircleAvatar(
                                        radius: 50,
                                        backgroundImage: NetworkImage(
                                          controller.photoUrl.value,
                                        ),
                                        onBackgroundImageError: (_, __) {
                                          // Fallback to initials if image fails
                                        },
                                        child:
                                            controller.photoUrl.value.isEmpty
                                                ? Text(
                                                  controller.getUserInitials(),
                                                  style: const TextStyle(
                                                    fontSize: 24,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                )
                                                : null,
                                      )
                                      : CircleAvatar(
                                        radius: 50,
                                        backgroundColor: AppColors.primary,
                                        child: Text(
                                          controller.getUserInitials(),
                                          style: const TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              controller.getDisplayName(),
                              style: textTheme.displaySmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '1200 XP',
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFCD7F32,
                                    ).withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.emoji_events,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Bronze',
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Personal Info Card - Updated with API data
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal Information',
                              style: textTheme.headlineSmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 16),
                            _buildInfoRow(
                              Icons.person,
                              'Full Name',
                              controller.name.value.isNotEmpty
                                  ? controller.name.value
                                  : 'N/A',
                              textTheme,
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              Icons.email,
                              'Email',
                              controller.email.value.isNotEmpty
                                  ? controller.email.value
                                  : 'N/A',
                              textTheme,
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              Icons.groups,
                              'Role',
                              controller.role.value.isNotEmpty
                                  ? controller.role.value.capitalize ?? 'N/A'
                                  : 'N/A',
                              textTheme,
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              Icons.calendar_today,
                              'Member Since',
                              controller.getFormattedMemberSince(),
                              textTheme,
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              Icons.fingerprint,
                              'User ID',
                              controller.unId.value.isNotEmpty
                                  ? controller.unId.value.substring(0, 8) +
                                      '...'
                                  : 'N/A',
                              textTheme,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.updateProfileScreen);
                      },
                      child: const Text('Update Profile'),
                    ),
                    const SizedBox(height: 20),

                    // My Badges (keeping original implementation)
                    Text(
                      'My Badges',
                      style: textTheme.headlineMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildBadge(
                                  '🕊️',
                                  'Peace Dove',
                                  AppColors.primary,
                                  textTheme,
                                ),
                                _buildBadge(
                                  '📜',
                                  'Scripture',
                                  AppColors.secondary,
                                  textTheme,
                                ),
                                _buildBadge(
                                  '👑',
                                  'King David',
                                  AppColors.oldTestament,
                                  textTheme,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildBadge(
                                  '⭐',
                                  'Star',
                                  AppColors.accent,
                                  textTheme,
                                ),
                                _buildBadge(
                                  '🙏',
                                  'Prayer',
                                  AppColors.psalms,
                                  textTheme,
                                ),
                                _buildBadge(
                                  '📖',
                                  'Bible Reader',
                                  AppColors.proverbs,
                                  textTheme,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // My Activities (keeping original implementation)
                    Text(
                      'My Activities',
                      style: textTheme.headlineMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildActivityCard(
                            'Recent Classes',
                            Icons.class_,
                            const Color(0xFFFFD54F),
                            textTheme,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildActivityCard(
                            'Bible Projects',
                            Icons.assignment,
                            const Color(0xFF81C784),
                            textTheme,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildActivityCard(
                            '1-on-1 Sessions',
                            Icons.person,
                            const Color(0xFFFF8A65),
                            textTheme,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildActivityCard(
                            'Achievements',
                            Icons.emoji_events,
                            const Color(0xFF9575CD),
                            textTheme,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Logout Button
                    Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListTile(
                        leading: const Icon(
                          Icons.logout,
                          color: Colors.redAccent,
                        ),
                        title: Text(
                          'Logout',
                          style: textTheme.bodyLarge?.copyWith(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onTap: () {
                          // Handle logout
                        },
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    TextTheme textTheme,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodySmall?.copyWith(color: Colors.black54),
              ),
              Text(
                value,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(
    String emoji,
    String title,
    Color color,
    TextTheme textTheme,
  ) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(0.3), width: 2),
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: textTheme.bodySmall,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildActivityCard(
    String title,
    IconData icon,
    Color color,
    TextTheme textTheme,
  ) {
    final deeperColor = HSLColor.fromColor(color).withLightness(0.6).toColor();
    final deeperSecondaryColor =
        HSLColor.fromColor(color).withLightness(0.35).toColor();

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [deeperColor, deeperSecondaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(77),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 28, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
