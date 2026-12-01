import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Precision AI Analysis',
      subtitle: 'Phase 01',
      description: 'Our neural engine analyzes your unique DNA of skills to find your perfect career path.',
      icon: Icons.auto_awesome_rounded,
    ),
    OnboardingData(
      title: 'Dynamic Growth Maps',
      subtitle: 'Phase 02',
      description: 'Follow real-time updated roadmaps that bridge the gap between where you are and where you want to be.',
      icon: Icons.track_changes_rounded,
    ),
    OnboardingData(
      title: 'Expert Interview Prep',
      subtitle: 'Phase 03',
      description: 'Practice with our AI Coach and optimize your CV to beat any ATS system in the world.',
      icon: Icons.verified_user_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Fakhama Background Blobs
          Positioned(
            top: -100,
            left: -100,
            child: CircleAvatar(radius: 150, backgroundColor: AppColors.primary.withOpacity(0.05)),
          ),
          Positioned(
            bottom: -50,
            right: -50,
            child: CircleAvatar(radius: 120, backgroundColor: AppColors.success.withOpacity(0.05)),
          ),

          SafeArea(
            child: Column(
              children: [
                // Skip Action
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: () => context.go('/login'),
                      child: Text(
                        'Skip',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // Content View
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentPage = index),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: constraints.maxHeight),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Glass Icon Holder
                                    Container(
                                      padding: const EdgeInsets.all(35),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.primary.withOpacity(0.1),
                                            blurRadius: 40,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        _pages[index].icon,
                                        size: 70,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 40),
                                    // Step Badge
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        _pages[index].subtitle.toUpperCase(),
                                        style: AppTextStyles.badgeText.copyWith(
                                          color: AppColors.primary,
                                          letterSpacing: 1.2,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Text(
                                      _pages[index].title,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.h1.copyWith(fontSize: 26, letterSpacing: -0.5),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      _pages[index].description,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.textSecondary,
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                // Bottom Control Bar
                Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Smooth Dots
                      Row(
                        children: List.generate(
                          _pages.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.only(right: 8),
                            height: 6,
                            width: _currentPage == index ? 24 : 6,
                            decoration: BoxDecoration(
                              color: _currentPage == index ? AppColors.primary : AppColors.grey200,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),

                      // Next Button
                      SizedBox(
                        width: 140,
                        child: AppButton(
                          text: _currentPage == _pages.length - 1 ? 'Start' : 'Next',
                          onPressed: () {
                            if (_currentPage < _pages.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOutQuart,
                              );
                            } else {
                              context.go('/login');
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
  });
}
