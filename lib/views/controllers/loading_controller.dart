// controllers/loading_controller.dart
import 'package:bible_app/views/widgets/loading/pulse_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingController extends GetxController {
  // Loading state
  final isLoading = false.obs;

  // Default loading configuration
  final Color _defaultColor = const Color(
    0xFF4CAF50,
  ); // Your app's primary color
  final IconData _defaultIcon = Icons.church;

  /// Show loading overlay with pulse animation
  ///
  /// [message] - Text to display below the loading animation
  /// [color] - Color of the loading circle (optional)
  /// [icon] - Icon to display in the loading circle (optional)
  /// [barrierDismissible] - Whether user can dismiss by tapping outside (default: false)
  void showLoading({
    required String message,
    Color? color,
    IconData? icon,
    bool barrierDismissible = false,
  }) {
    if (isLoading.value) {
      // If already showing loading, hide previous one first
      hideLoading();
    }

    isLoading.value = true;

    Get.dialog(
      PulseLoading(
        message: message,
        color: color ?? _defaultColor,
        icon: icon ?? _defaultIcon,
      ),
      barrierDismissible: barrierDismissible,
      barrierColor: Colors.black.withOpacity(0.5),
    );

    print('🔄 Loading shown: $message');
  }

  /// Hide loading overlay
  void hideLoading() {
    if (isLoading.value && Get.isDialogOpen == true) {
      isLoading.value = false;
      Get.back();
      print('✅ Loading hidden');
    }
  }

  /// Show loading for authentication operations
  void showAuthLoading(String message) {
    showLoading(message: message, icon: Icons.lock, color: _defaultColor);
  }

  /// Show loading for search operations
  void showSearchLoading(String message) {
    showLoading(message: message, icon: Icons.search, color: _defaultColor);
  }

  /// Show loading for upload operations
  void showUploadLoading(String message) {
    showLoading(
      message: message,
      icon: Icons.cloud_upload,
      color: const Color(0xFF2196F3), // Blue for uploads
    );
  }

  /// Show loading for download operations
  void showDownloadLoading(String message) {
    showLoading(
      message: message,
      icon: Icons.cloud_download,
      color: const Color(0xFF4CAF50), // Green for downloads
    );
  }

  /// Show loading for sync operations
  void showSyncLoading(String message) {
    showLoading(
      message: message,
      icon: Icons.sync,
      color: const Color(0xFF9C27B0), // Purple for sync
    );
  }

  /// Show loading for delete operations
  void showDeleteLoading(String message) {
    showLoading(
      message: message,
      icon: Icons.delete,
      color: const Color(0xFFF44336), // Red for delete
    );
  }

  /// Show loading for save operations
  void showSaveLoading(String message) {
    showLoading(
      message: message,
      icon: Icons.save,
      color: const Color(0xFF4CAF50), // Green for save
    );
  }

  /// Auto-hide loading after a timeout (use with caution)
  void showLoadingWithTimeout({
    required String message,
    Color? color,
    IconData? icon,
    Duration timeout = const Duration(seconds: 30),
  }) {
    showLoading(message: message, color: color, icon: icon);

    // Auto-hide after timeout
    Future.delayed(timeout, () {
      if (isLoading.value) {
        hideLoading();
        print('⚠️ Loading auto-hidden after timeout');
      }
    });
  }

  /// Force hide loading (emergency method)
  void forceHideLoading() {
    isLoading.value = false;
    if (Get.isDialogOpen == true) {
      Get.back();
    }
    print('🚨 Loading force hidden');
  }

  @override
  void onClose() {
    // Clean up when controller is disposed
    if (isLoading.value) {
      forceHideLoading();
    }
    super.onClose();
  }
}
