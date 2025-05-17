// lib/app/views/auth/forgot_password_screen.dart
import 'package:bible_app/app/routes/app_pages.dart';
import 'package:bible_app/app/theme/app_colors.dart';
import 'package:bible_app/app/theme/text_theme.dart';
import 'package:bible_app/app/views/widgets/app_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isEmailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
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
            'Forgot Password',
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child:
                _isEmailSent
                    ? _buildSuccessView(textTheme)
                    : _buildEmailForm(textTheme),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailForm(TextTheme textTheme) {
    return Column(
      children: [
        // Forgot password illustration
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
                  AppColors.oldTestament.withAlpha(70),
                  AppColors.primary.withAlpha(70),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Icon(
                Icons.lock_reset,
                size: 100,
                color: AppColors.oldTestament,
              ),
            ),
          ),
        ),

        const SizedBox(height: 32),

        // Instructions
        Text(
          'Reset Your Password',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        Text(
          'Enter your email address and we\'ll send you instructions to reset your password.',
          style: textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 32),

        // Email form
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'Email Address',
                    prefixIcon: Icon(Icons.email, color: AppColors.primary),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    ).hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Send Reset Link Button
              ElevatedButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.otpVerificationScreen);
                },
                child: Text(
                  'Send Reset Link',
                  style: textTheme.labelMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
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
              '"Cast all your anxiety on him because he cares for you." - 1 Peter 5:7',
              style: AppTextTheme.verseStyle.copyWith(
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessView(TextTheme textTheme) {
    return Column(
      children: [
        // Success illustration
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
                  AppColors.success.withAlpha(70),
                  AppColors.primary.withAlpha(70),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Icon(
                Icons.check_circle_outline,
                size: 100,
                color: AppColors.success,
              ),
            ),
          ),
        ),

        const SizedBox(height: 32),

        // Success message
        Text(
          'Email Sent!',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.success,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.success.withAlpha(100),
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Text(
                'We\'ve sent password reset instructions to:',
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _emailController.text,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Check your inbox and follow the link to reset your password.',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Back to Login Button
        ElevatedButton.icon(
          onPressed: () {
            // Go back to login screen
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          label: Text(
            'Back to Login',
            style: textTheme.labelMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Didn't receive email
        TextButton.icon(
          onPressed: () {
            // Return to email entry form
            setState(() {
              _isEmailSent = false;
            });
          },
          icon: const Icon(Icons.refresh, color: AppColors.secondary),
          label: Text(
            'Didn\'t receive the email? Try again',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.secondary,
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
              '"The LORD is my rock, my fortress and my deliverer; my God is my rock, in whom I take refuge." - Psalm 18:2',
              style: AppTextTheme.verseStyle.copyWith(
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
