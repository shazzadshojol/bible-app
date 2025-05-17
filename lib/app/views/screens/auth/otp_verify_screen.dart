// lib/app/views/auth/otp_verification_screen.dart
import 'package:bible_app/app/routes/app_pages.dart';
import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/theme/text_theme.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  // Mock timer countdown
  int _secondsRemaining = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    // Simulate countdown timer (in a real app, you'd use a proper timer)
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _secondsRemaining = 0;
        _canResend = true;
      });
    });
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _verifyOtp() {
    // Collect OTP from controllers
    String otp = _otpControllers.map((controller) => controller.text).join();

    // Check if OTP is complete
    if (otp.length == 6) {
      // Mock verification
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('OTP Verified Successfully!'),
          backgroundColor: AppColors.success,
        ),
      );

      // Navigate to password reset or home screen
      Future.delayed(const Duration(seconds: 1), () {
        Get.toNamed(AppRoutes.changePasswordScreen);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a complete OTP'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'OTP Verification',
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // OTP illustration
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.secondary.withAlpha(80),
                          AppColors.primary.withAlpha(80),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.sms_outlined,
                        size: 100,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // OTP instructions
                Text(
                  'Enter Verification Code',
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                Text(
                  'We\'ve sent a 6-digit code to your phone number or email. Enter it below to verify your account.',
                  style: textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                // OTP input fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) => _buildOtpField(index)),
                ),

                const SizedBox(height: 32),

                // Verify button
                ElevatedButton(
                  onPressed: _verifyOtp,
                  child: Text(
                    'Verify OTP',
                    style: textTheme.labelMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Didn't receive code section
                Text(
                  'Didn\'t receive the code?',
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                // Resend code button
                TextButton.icon(
                  onPressed:
                      _canResend
                          ? () {
                            // Resend OTP logic
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('OTP resent successfully!'),
                              ),
                            );
                            setState(() {
                              _secondsRemaining = 60;
                              _canResend = false;

                              // Clear OTP fields
                              for (var controller in _otpControllers) {
                                controller.clear();
                              }
                              FocusScope.of(
                                context,
                              ).requestFocus(_focusNodes[0]);
                            });
                            // Simulate countdown timer again
                            Future.delayed(const Duration(seconds: 3), () {
                              setState(() {
                                _secondsRemaining = 0;
                                _canResend = true;
                              });
                            });
                          }
                          : null,
                  icon: Icon(
                    Icons.refresh,
                    color: _canResend ? AppColors.primary : Colors.grey,
                  ),
                  label: Text(
                    _canResend
                        ? 'Resend Code'
                        : 'Resend in $_secondsRemaining seconds',
                    style: textTheme.bodyMedium?.copyWith(
                      color: _canResend ? AppColors.primary : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Bible Verse at Bottom
                Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8E1), // Light amber background
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '"The LORD is my strength and my shield; my heart trusts in him, and he helps me." - Psalm 28:7',
                      style: AppTextTheme.verseStyle.copyWith(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return Container(
      width: 50,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 5) {
              // Move to next field
              FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
            } else {
              // Last field, hide keyboard
              FocusScope.of(context).unfocus();
            }
          } else if (value.isEmpty && index > 0) {
            // Move to previous field if empty
            FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
          }
        },
      ),
    );
  }
}
