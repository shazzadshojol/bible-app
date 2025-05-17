// lib/app/views/widgets/my_app_bar.dart
import 'package:flutter/material.dart';

class AppCustomBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showNotificationIcon;
  final bool showProfileIcon;
  final VoidCallback? onBackPressed;
  final VoidCallback? onNotificationPressed;
  final VoidCallback? onProfilePressed;
  final Color? backgroundColor;
  final List<Widget>? actions;
  final double horizontalPadding;

  const AppCustomBar({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.showNotificationIcon = true,
    this.showProfileIcon = true,
    this.onBackPressed,
    this.onNotificationPressed,
    this.onProfilePressed,
    this.backgroundColor,
    this.actions,
    this.horizontalPadding = 16.0, // Match the default padding in HomePage
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Container(
        height: kToolbarHeight,
        color: backgroundColor ?? const Color(0xFF5E35B1),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Leading section (back button or profile)
              if (showBackButton)
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: onBackPressed ?? () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                )
              else if (showProfileIcon)
                GestureDetector(
                  onTap: onProfilePressed,
                  child: const CircleAvatar(
                    backgroundColor: Colors.amber,
                    radius: 18,
                    child: Icon(Icons.person, size: 22, color: Colors.white),
                  ),
                )
              else
                const SizedBox(width: 40), // Placeholder for spacing
              // Title section (centered)
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    style: textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              // Actions section (notification icon or custom)
              if (actions != null)
                Row(mainAxisSize: MainAxisSize.min, children: actions!)
              else if (showNotificationIcon)
                IconButton(
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                  ),
                  onPressed:
                      onNotificationPressed ??
                      () {
                        // Default notification action
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Notifications')),
                        );
                      },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                )
              else
                const SizedBox(width: 40), // Placeholder for spacing
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
