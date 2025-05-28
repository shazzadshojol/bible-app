// controllers/parent_search_controller.dart
import 'package:bible_app/data/api_services/api_service.dart';
import 'package:bible_app/data/constants/app_urls.dart';
import 'package:bible_app/data/local/shared_preferences.dart';
import 'package:bible_app/views/controllers/loading_controller.dart';
import 'package:bible_app/views/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentSearchController extends GetxController {
  final LoadingController _loadingController = Get.find<LoadingController>();

  // Search results
  final parentFound = false.obs;
  final parentData = Rxn<Map<String, dynamic>>();
  final searchCompleted = false.obs;

  // Search for parent by email
  Future<void> searchParentByEmail(String email) async {
    try {
      print('🔍 Starting parent search for: $email');

      searchCompleted.value = false;
      parentFound.value = false;
      parentData.value = null;

      _loadingController.showSearchLoading('Searching for parent...');

      // Get the auth token from SharedPreferences
      final token = SharedPreferencesService.getToken();

      if (token == null || token.isEmpty) {
        _loadingController.hideLoading();
        CustomSnackBar.showError(
          'Authentication required. Please log in again.',
        );
        print('❌ No auth token found');
        return;
      }

      final response = await ApiService.post(
        AppUrls.searchParent,
        data: {"email": email},
      );

      print('📦 Parent search response status: ${response.data['status']}');

      if (response.data['status'] == true) {
        final responseData = response.data['data'];

        print('✅ Parent found: ${responseData['name']}');

        // Store parent data
        parentData.value = {
          'un_id': responseData['un_id'],
          'name': responseData['name'],
          'email': responseData['email'],
        };

        parentFound.value = true;
        searchCompleted.value = true;

        _loadingController.hideLoading();
        CustomSnackBar.showSuccess('Parent found successfully!');
      } else {
        final errorMessage =
            response.data['message'] ??
            'Parent not found with this email address';

        parentFound.value = false;
        searchCompleted.value = true;

        _loadingController.hideLoading();
        CustomSnackBar.showError(errorMessage);
        print('❌ Parent not found: $errorMessage');
      }
    } catch (e) {
      parentFound.value = false;
      searchCompleted.value = true;

      _loadingController.hideLoading();

      // Check if it's an authentication error
      if (e.toString().contains('401') ||
          e.toString().contains('Unauthorized')) {
        CustomSnackBar.showError('Session expired. Please log in again.');
        // Optionally, navigate to login screen
      } else {
        CustomSnackBar.showError('Parent Not Found!');
      }

      print('❌ Parent search error: $e');
    }
  }

  // Send access request to found parent
  Future<void> sendAccessRequest({
    required String parentId,
    required String studentName,
    required String studentEmail,
  }) async {
    try {
      print('📨 Sending access request to parent: $parentId');

      _loadingController.showLoading(
        message: 'Sending access request...',
        icon: Icons.send,
        color: const Color(0xFF4CAF50),
      );

      final response = await ApiService.post(
        AppUrls.requestParent,
        data: {"parent_un_id": parentId},
      );

      print('📦 Access request response status: ${response.data['status']}');

      if (response.data['status'] == true) {
        final responseMessage =
            response.data['message'] ?? 'Access request sent successfully!';

        _loadingController.hideLoading();
        CustomSnackBar.showSuccess(responseMessage);

        print('✅ Access request sent successfully');

        // Navigate back to login
        // Get.offAllNamed('/login');
      } else {
        final errorMessage =
            response.data['message'] ?? 'Failed to send access request';
        _loadingController.hideLoading();
        CustomSnackBar.showError(errorMessage);
        print('❌ Access request failed: $errorMessage');
      }
    } catch (e) {
      final errorMessage = ApiService.getErrorMessage(e);
      _loadingController.hideLoading();
      CustomSnackBar.showError(errorMessage);
      print('❌ Access request error: $e');
    }
  }

  // Reset search state
  void resetSearch() {
    parentFound.value = false;
    parentData.value = null;
    searchCompleted.value = false;
  }
}
