// controllers/student_profile_controller.dart
import 'package:bible_app/data/api_services/api_service.dart';
import 'package:bible_app/data/constants/app_urls.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class StudentProfileController extends GetxController {
  // Observable variables
  var isLoading = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;

  // Profile data observables
  var unId = ''.obs;
  var name = ''.obs;
  var email = ''.obs;
  var photoUrl = ''.obs;
  var role = ''.obs;
  var createdAt = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfileData();
  }

  // Fetch profile data from API
  Future<void> fetchProfileData() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      if (kDebugMode) {
        print('🔄 Fetching student profile data...');
      }

      final response = await ApiService.get(AppUrls.studentProfile);

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (kDebugMode) {
          print('✅ Profile data received: $responseData');
        }

        // Check if response has the expected structure
        if (responseData['status'] == true && responseData['data'] != null) {
          final profileData = responseData['data'];

          // Update observable variables
          unId.value = profileData['un_id'] ?? '';
          name.value = profileData['name'] ?? '';
          email.value = profileData['email'] ?? '';
          photoUrl.value = profileData['photo_url'] ?? '';
          role.value = profileData['role'] ?? '';
          createdAt.value = profileData['created_at'] ?? '';

          if (kDebugMode) {
            print('✅ Profile data updated successfully');
            print('📋 Name: ${name.value}');
            print('📋 Email: ${email.value}');
            print('📋 Role: ${role.value}');
          }
        } else {
          hasError.value = true;
          errorMessage.value = 'Invalid response format';

          if (kDebugMode) {
            print('❌ Invalid response format');
          }
        }
      } else {
        hasError.value = true;
        errorMessage.value = 'Failed to load profile data';

        if (kDebugMode) {
          print('❌ Failed to load profile data: ${response.statusCode}');
        }
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = ApiService.getErrorMessage(e);

      if (kDebugMode) {
        print('❌ Error fetching profile data: $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh profile data
  Future<void> refreshProfile() async {
    await fetchProfileData();
  }

  // Get formatted member since date
  String getFormattedMemberSince() {
    if (createdAt.value.isEmpty) return 'N/A';

    try {
      final dateTime = DateTime.parse(createdAt.value);
      final months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];

      return '${months[dateTime.month - 1]} ${dateTime.year}';
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error formatting date: $e');
      }
      return 'N/A';
    }
  }

  // Get user initials for avatar
  String getUserInitials() {
    if (name.value.isEmpty) return 'U';

    final nameParts = name.value.trim().split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    } else {
      return nameParts[0][0].toUpperCase();
    }
  }

  // Get display name (first name only)
  String getDisplayName() {
    if (name.value.isEmpty) return 'User';

    final nameParts = name.value.trim().split(' ');
    return nameParts[0];
  }
}
