import 'package:bible_app/data/api_services/api_service.dart';
import 'package:bible_app/data/constants/app_urls.dart';
import 'package:bible_app/data/local/shared_preferences.dart';
import 'package:bible_app/routes/app_pages.dart';
import 'package:bible_app/views/controllers/loading_controller.dart';
import 'package:bible_app/views/widgets/custom_snackbar.dart';
import 'package:get/get.dart';

// latest auth controller
class AuthController extends GetxController {
  final LoadingController _loadingController = Get.put(LoadingController());

  // Loading states
  final isRegistering = false.obs;
  final isLoggingIn = false.obs;
  final isInitializing = true.obs;

  // User data observables
  final isLoggedIn = false.obs;
  final userToken = ''.obs;
  final userId = ''.obs;
  final userRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      isInitializing.value = true;

      await Future.delayed(const Duration(milliseconds: 1500));

      final token = SharedPreferencesService.getToken();
      final savedUserId = SharedPreferencesService.getUserId();
      final savedUserRole = SharedPreferencesService.getUserRole();
      final loginStatus = SharedPreferencesService.isLoggedIn();

      print('🔍 App Initialization:');
      print('Token exists: ${token != null}');
      print('User ID: $savedUserId');
      print('User Role: $savedUserRole');
      print('Login Status: $loginStatus');

      if (token != null &&
          loginStatus &&
          savedUserId != null &&
          savedUserId.isNotEmpty) {
        userToken.value = token;
        userId.value = savedUserId;
        userRole.value = savedUserRole ?? 'student';
        isLoggedIn.value = true;

        print('✅ User is logged in, going to home');
        Get.offAllNamed(AppRoutes.bottomNav);
      } else {
        print('❌ User not logged in, going to login');
        clearUserState();
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      print('❌ App initialization error: $e');
      clearUserState();
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isInitializing.value = false;
    }
  }

  void clearUserState() {
    userToken.value = '';
    userId.value = '';
    userRole.value = '';
    isLoggedIn.value = false;
  }

  Future<void> registerStudent({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      print('🔵 Starting registration for: $email');

      isRegistering.value = true;
      _loadingController.showAuthLoading('Creating your account...');

      final response = await ApiService.post(
        AppUrls.studentRegister,
        data: {"name": name, "email": email, "password": password},
      );

      print('📦 Registration response status: ${response.data['status']}');

      if (response.data['status'] == true) {
        final responseData = response.data['data'];
        final token = responseData['token'];
        final unId = responseData['un_id'];
        final message = response.data['message'];

        print('✅ Registration successful');

        // Save user data
        await SharedPreferencesService.saveToken(token);
        await SharedPreferencesService.saveUserId(unId);
        await SharedPreferencesService.saveUserRole('student');
        await SharedPreferencesService.setLoggedIn(true);

        // Update state
        userToken.value = token;
        userId.value = unId;
        userRole.value = 'student';
        isLoggedIn.value = true;

        _loadingController.hideLoading();
        CustomSnackBar.showSuccess(message);

        Get.offAllNamed(AppRoutes.login);
      } else {
        final errorMessage = response.data['message'] ?? 'Registration failed';
        _loadingController.hideLoading();
        CustomSnackBar.showError(errorMessage);
        print('❌ Registration failed: $errorMessage');
      }
    } catch (e) {
      final errorMessage = ApiService.getErrorMessage(e);
      _loadingController.hideLoading();
      CustomSnackBar.showError(errorMessage);
      print('❌ Registration error: $e');
    } finally {
      isRegistering.value = false;
    }
  }

  Future<void> loginStudent({
    required String email,
    required String password,
  }) async {
    try {
      print('🔵 Starting login for: $email');

      isLoggingIn.value = true;
      _loadingController.showAuthLoading('Signing you in...');

      final response = await ApiService.post(
        AppUrls.studentLogin,
        data: {"email": email, "password": password},
      );

      print('📦 Login response status: ${response.data['status']}');

      if (response.data['status'] == true) {
        // Account is approved - full login
        final responseData = response.data['data'];
        final userInfo = response.data['user'];
        final token = responseData['token'];
        final unId = userInfo['un_id'];
        final message = response.data['message'];

        print('✅ Login successful - Account approved');
        print('🔍 Token: $token');
        print('🔍 User ID: $unId');

        // Save user data for approved account
        await SharedPreferencesService.saveToken(token);
        await SharedPreferencesService.saveUserId(unId);
        await SharedPreferencesService.saveUserRole('student');
        await SharedPreferencesService.setLoggedIn(true);

        // Update state
        userToken.value = token;
        userId.value = unId;
        userRole.value = 'student';
        isLoggedIn.value = true;

        _loadingController.hideLoading();
        CustomSnackBar.showSuccess(message);

        Get.offAllNamed(AppRoutes.bottomNav);
      } else {
        // Account not approved but credentials are valid
        final errorMessage = response.data['message'] ?? 'Login failed';

        // Check if we still received token and user data for unapproved account
        if (response.data['data'] != null &&
            response.data['data']['token'] != null &&
            response.data['user'] != null) {
          // Also check for user object
          final responseData = response.data['data'];
          final userInfo = response.data['user'];
          final token = responseData['token'];
          final unId = userInfo['un_id'];

          print('🟡 Account not approved but token received');

          // Save token for API access (but don't set as fully logged in)
          await SharedPreferencesService.saveToken(token);
          await SharedPreferencesService.saveUserId(unId);
          await SharedPreferencesService.saveUserRole('student');
          // Don't set logged in to true for unapproved accounts
          await SharedPreferencesService.setLoggedIn(false);

          // Update state for limited access
          userToken.value = token;
          userId.value = unId;
          userRole.value = 'student';
          isLoggedIn.value = false;

          _loadingController.hideLoading();
          CustomSnackBar.showError(errorMessage);
        } else {
          // No token received - invalid credentials
          _loadingController.hideLoading();
          CustomSnackBar.showError(errorMessage);
          print('❌ Login failed: $errorMessage');
        }
      }
    } catch (e) {
      final errorMessage = ApiService.getErrorMessage(e);
      _loadingController.hideLoading();
      CustomSnackBar.showError(errorMessage);
      print('❌ Login error: $e');
    } finally {
      isLoggingIn.value = false;
    }
  }

  Future<void> logout() async {
    try {
      print('🔵 Logging out user');

      _loadingController.showAuthLoading('Signing you out...');

      await SharedPreferencesService.clearUserData();
      clearUserState();

      _loadingController.hideLoading();
      Get.offAllNamed(AppRoutes.login);
      CustomSnackBar.showSuccess('Logged out successfully');
    } catch (e) {
      print('❌ Logout error: $e');
      _loadingController.hideLoading();
      CustomSnackBar.showError('Logout failed');
    }
  }
}
