import 'package:bible_app/views/screens/auth/change_password_screen.dart';
import 'package:bible_app/views/screens/auth/forgot_password_screen.dart';
import 'package:bible_app/views/screens/auth/login_screen.dart';
import 'package:bible_app/views/screens/auth/otp_verify_screen.dart';
import 'package:bible_app/views/screens/auth/reset_password_screen.dart';
import 'package:bible_app/views/screens/auth/signup_screen.dart';
import 'package:bible_app/views/screens/auth/update_profile_screen.dart';
import 'package:bible_app/views/screens/auth/verify_email_screen.dart';
import 'package:bible_app/views/screens/badges_screen.dart';
import 'package:bible_app/views/screens/bottom_nav.dart';
import 'package:bible_app/views/screens/class_details_screen.dart';
import 'package:bible_app/views/screens/home_page.dart';
import 'package:bible_app/views/screens/one_to_one_learning.dart';
import 'package:bible_app/views/screens/project_uplode_screen.dart';
import 'package:bible_app/views/screens/request_parent/request_parent_access_screen.dart';
import 'package:bible_app/views/screens/splash_screen.dart';
import 'package:bible_app/views/screens/student_profile.dart';
import 'package:get/get.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.signUp, page: () => const SignupScreen()),
    GetPage(
      name: AppRoutes.verifyEmailScreen,
      page: () => const VerifyEmailScreen(),
    ),
    GetPage(
      name: AppRoutes.otpVerificationScreen,
      page: () => const OtpVerificationScreen(),
    ),
    GetPage(
      name: AppRoutes.forgotPasswordScreen,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.resetPasswordScreen,
      page: () => const ResetPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.changePasswordScreen,
      page: () => const ChangePasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.updateProfileScreen,
      page: () => const UpdateProfileScreen(),
    ),
    GetPage(name: AppRoutes.bottomNav, page: () => const BottomNav()),
    GetPage(name: AppRoutes.homePage, page: () => const HomePage()),
    // In app_pages.dart
    GetPage(
      name: AppRoutes.classDetailsScreen,
      page: () {
        final args = Get.arguments;
        bool showBackButton = true; // Default value

        if (args != null && args is Map && args.containsKey('showBackButton')) {
          showBackButton = args['showBackButton'];
        }

        return ClassDetailsScreen(showBackButton: showBackButton);
      },
    ),
    GetPage(
      name: AppRoutes.projectUplodeScreen,
      page: () {
        final args = Get.arguments;
        bool showBackButton = true;

        if (args != null && args is Map && args.containsKey('showBackButton')) {
          showBackButton = args['showBackButton'];
        }

        return ProjectUploadScreen(showBackButton: showBackButton);
      },
    ),
    GetPage(
      name: AppRoutes.studentProfileScreen,
      page: () => const StudentProfile(),
    ),
    GetPage(
      name: AppRoutes.oneOnOneLearningPage,
      page: () => const OneOnOneLearningPage(),
    ),
    GetPage(name: AppRoutes.badgesScreen, page: () => const BadgesScreen()),
    GetPage(
      name: AppRoutes.requestParentAccess,
      page: () => const RequestParentAccessScreen(),
    ),
  ];
}

abstract class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const signUp = '/signUp';
  static const verifyEmailScreen = '/verify-email-screen';
  static const otpVerificationScreen = '/otp-verification-screen';
  static const forgotPasswordScreen = '/forgot-password-screen';
  static const resetPasswordScreen = '/reset-password-screen';
  static const changePasswordScreen = '/change-password-screen';
  static const updateProfileScreen = '/update-profile-screen';
  static const bottomNav = '/bottom-nav';
  static const homePage = '/home-page';
  static const classDetailsScreen = '/class-details-screen';
  static const projectUplodeScreen = '/project-uplode-screen';
  static const studentProfileScreen = '/student-profile-screen';
  static const oneOnOneLearningPage = '/1-to-1--learning';
  static const badgesScreen = '/badges-screen';
  static const requestParentAccess = '/request-parent-access';
}
