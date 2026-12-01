import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:career_ai/core/theme/app_colors.dart';
import 'package:career_ai/features/profile/presentation/providers/user_profile_provider.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  int _currentStep = 2; // Fixed to 2 for now based on the image
  String _selectedExperience = "Junior (0-2 yrs)";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: _buildSkillsStep(),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFDBEAFE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("STEP 2 OF 3",
                  style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 11)),
              ),
              const Text("Skills & Expertise",
                style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 14)),
              TextButton(
                onPressed: () {},
                child: const Text("Skip for now",
                  style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w600, fontSize: 13))
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Progress Bar
          Row(
            children: [
              Expanded(child: Container(height: 5, decoration: BoxDecoration(color: const Color(0xFF1E40AF), borderRadius: BorderRadius.circular(10)))),
              const SizedBox(width: 4),
              Expanded(child: Container(height: 5, decoration: BoxDecoration(color: const Color(0xFF1E40AF), borderRadius: BorderRadius.circular(10)))),
              const SizedBox(width: 4),
              Expanded(child: Container(height: 5, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(10)))),
            ],
          ),
          const SizedBox(height: 20),
          // Info Chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.graduationCap, size: 16, color: Color(0xFF1E40AF)),
                SizedBox(width: 8),
                Text("King Saud University • Computer Science '25",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
                SizedBox(width: 6),
                Icon(Icons.check_circle, size: 14, color: Color(0xFF94A3B8)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("What are your core skills?",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
        const SizedBox(height: 8),
        const Text("Add your technical stack and soft skills so our AI can calibrate your personalized roadmap.",
          style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w500, fontSize: 14, height: 1.4)),
        const SizedBox(height: 24),

        // Technical Stack Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(LucideIcons.code, size: 18, color: Color(0xFF1E40AF)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Technical Stack", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1E293B))),
                        Text("Tap to add or toggle relevant skills", style: TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
                    child: const Text("5 selected", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 10)),
                  )
                ],
              ),
              const SizedBox(height: 20),
              // Search Input
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.search, size: 18, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "e.g. Flutter, Python, SQL...",
                          hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E40AF),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        minimumSize: const Size(0, 32),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.add, size: 14),
                          SizedBox(width: 4),
                          Text("Add", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Skills Wrap
              Wrap(
                spacing: 8,
                runSpacing: 10,
                children: [
                  _buildSkillTag("Flutter", true),
                  _buildSkillTag("Dart", true),
                  _buildSkillTag("FastAPI", true),
                  _buildSkillTag("Python", false),
                  _buildSkillTag("PostgreSQL", false),
                  _buildSkillTag("Git & GitHub", true),
                  _buildSkillTag("Docker", false),
                  _buildSkillTag("REST APIs", true),
                ],
              ),
              const SizedBox(height: 20),
              // AI Diagnostic Box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.sparkles, size: 16, color: Color(0xFF1E40AF)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text.rich(
                        TextSpan(
                          text: "Based on your Computer Science track, adding ",
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF1E40AF)),
                          children: [
                            TextSpan(text: "PostgreSQL", style: TextStyle(fontWeight: FontWeight.w800)),
                            TextSpan(text: " improves match rate by 18%."),
                          ]
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Experience Level Section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Experience Level", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF1E293B))),
                SizedBox(height: 2),
                Text("Calibrate interview drills & salary expectations", style: TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
              ],
            ),
            Icon(LucideIcons.info, size: 18, color: const Color(0xFF94A3B8)),
          ],
        ),
        const SizedBox(height: 16),
        _buildExperienceCard("Student / No experience", "Academics, course projects & self-study", LucideIcons.graduationCap, false),
        const SizedBox(height: 12),
        _buildExperienceCard("Junior (0-2 yrs)", "Internships, entry roles or verified freelan...", LucideIcons.medal, true, isRecommended: true),
        const SizedBox(height: 12),
        _buildExperienceCard("Mid-level (2+ yrs)", "Full production ownership & feature delive...", LucideIcons.award, false),
      ],
    );
  }

  Widget _buildSkillTag(String name, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1E40AF) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(name, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 12)),
          const SizedBox(width: 4),
          Icon(isSelected ? Icons.check : Icons.add, size: 14, color: isSelected ? Colors.white : const Color(0xFF94A3B8)),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(String title, String sub, IconData icon, bool selected, {bool isRecommended = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF1E40AF) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? const Color(0xFF1E40AF) : const Color(0xFFE2E8F0)),
        boxShadow: selected ? [BoxShadow(color: const Color(0xFF1E40AF).withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 5))] : null,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: selected ? Colors.white.withOpacity(0.1) : const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 20, color: selected ? Colors.white : const Color(0xFF1E40AF)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: selected ? Colors.white : const Color(0xFF1E293B))),
                    if (isRecommended) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                        child: const Text("Recommended", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 9)),
                      )
                    ]
                  ],
                ),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(fontSize: 11, color: selected ? Colors.white70 : const Color(0xFF64748B), fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: selected ? Colors.white : const Color(0xFFE2E8F0), width: 2),
            ),
            child: selected ? Center(child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))) : null,
          )
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF1F5F9), width: 1.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text("Back", style: TextStyle(fontWeight: FontWeight.w700)),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF1E293B),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E40AF),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Continue to Goals", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
