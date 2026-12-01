import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Brand Logo
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.auto_awesome, color: AppColors.primary, size: 30),
                ),
              ),
              const SizedBox(height: 20),
              Text('Join CareerAI', style: AppTextStyles.h2.copyWith(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
              const SizedBox(height: 8),
              Text(
                'Start your journey towards a smarter, AI-driven professional future.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.4, fontSize: 14),
              ),
              const SizedBox(height: 24),

              // Custom Toggle Tab
              Container(
                height: 52,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => context.go('/login'),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text('Log In',
                            style: TextStyle(color: AppColors.textSecondary.withOpacity(0.8), fontWeight: FontWeight.w600, fontSize: 14)),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
                          ],
                        ),
                        child: const Text('Create Account',
                          style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.textPrimary, fontSize: 14)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Full Name Field
              _buildFieldLabel('Full Name'),
              const SizedBox(height: 8),
              _buildCustomTextField(
                hint: 'John Doe',
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 24),

              // Email Field
              _buildFieldLabel('Email Address'),
              const SizedBox(height: 8),
              _buildCustomTextField(
                hint: 'name@example.com',
                prefixIcon: Icons.alternate_email_rounded,
              ),
              const SizedBox(height: 24),

              // Password Field
              _buildFieldLabel('Password'),
              const SizedBox(height: 8),
              _buildCustomTextField(
                hint: 'Minimum 8 characters',
                prefixIcon: Icons.lock_outline_rounded,
                suffixIcon: Icons.visibility_outlined,
                isPassword: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.verified_user_outlined, size: 14, color: AppColors.success.withOpacity(0.8)),
                  const SizedBox(width: 6),
                  Text('Password security: High',
                    style: AppTextStyles.caption.copyWith(fontSize: 11, color: AppColors.success, fontWeight: FontWeight.bold)),
                ],
              ),

              const SizedBox(height: 32),

              // Create Account Button
              AppButton(
                text: 'Create Pro Account',
                icon: const Icon(Icons.bolt_rounded, color: Colors.white, size: 18),
                onPressed: () => context.go('/profile-setup'),
              ),

              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.grey200, thickness: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('OR JOIN WITH', style: AppTextStyles.caption.copyWith(letterSpacing: 1.2, fontWeight: FontWeight.w700, color: AppColors.textSecondary.withOpacity(0.6))),
                  ),
                  Expanded(child: Divider(color: AppColors.grey200, thickness: 1)),
                ],
              ),
              const SizedBox(height: 20),

              // Social Button (Safe Fix)
              _buildSocialButton(
                label: 'Join with Google',
                onTap: () {},
              ),

              const SizedBox(height: 24),

              // Promo Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.success.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                      ),
                      child: const Icon(Icons.rocket_launch_outlined, color: AppColors.success, size: 22),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Free AI Growth Roadmap',
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF166534))),
                          const SizedBox(height: 4),
                          Text('Unlock your personalized path to top-tier companies.',
                            style: AppTextStyles.caption.copyWith(fontSize: 11, color: const Color(0xFF166534).withOpacity(0.7))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              Text.rich(
                TextSpan(
                  text: 'By signing up, you agree to CareerAI ',
                  style: AppTextStyles.caption.copyWith(fontSize: 11, color: AppColors.textSecondary),
                  children: [
                    TextSpan(text: 'Terms', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    const TextSpan(text: ' & '),
                    TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textPrimary)),
    );
  }

  Widget _buildCustomTextField({
    required String hint,
    required IconData prefixIcon,
    IconData? suffixIcon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey200),
      ),
      child: TextField(
        obscureText: isPassword,
        style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon, size: 20, color: AppColors.textPrimary.withOpacity(0.6)),
          suffixIcon: suffixIcon != null ? Icon(suffixIcon, size: 20, color: AppColors.textSecondary.withOpacity(0.4)) : null,
          hintText: hint,
          hintStyle: TextStyle(color: AppColors.textPrimary.withOpacity(0.3), fontSize: 15, fontWeight: FontWeight.normal),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildSocialButton({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.g_mobiledata_rounded, size: 35, color: AppColors.primary),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
