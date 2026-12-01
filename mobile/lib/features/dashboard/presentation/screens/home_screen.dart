import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:career_ai/features/profile/presentation/providers/user_profile_provider.dart';
import 'package:career_ai/core/theme/app_colors.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildUserHeader(profile),
            const SizedBox(height: 16),
            _buildProfileCompletionCard(context),
            const SizedBox(height: 24),
            _buildReadinessScoreCard(),
            const SizedBox(height: 24),
            _buildSectionHeader("Core Drills & Tools", "Tap to inspect"),
            const SizedBox(height: 12),
            _buildToolsGrid(context),
            const SizedBox(height: 24),
            _buildActiveRoadmapSection(context),
            const SizedBox(height: 24),
            _buildSectionHeader("Recommended Next Actions", "2 high-impact tasks"),
            const SizedBox(height: 12),
            _buildNextActionsList(),
            const SizedBox(height: 16),
            _buildCoachCTA(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leadingWidth: 160,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Color(0xFF1E40AF),
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 14),
            ),
            const SizedBox(width: 8),
            const Text('CareerAI',
              style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: -0.5)),
          ],
        ),
      ),
      title: const Text('Home',
        style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 16)),
      actions: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            IconButton(
              icon: const Icon(LucideIcons.bell, color: Color(0xFF64748B), size: 22),
              onPressed: () {},
            ),
            Positioned(
              right: 14,
              top: 14,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2)
                )
              ),
            )
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16, left: 4),
          child: GestureDetector(
            onTap: () => context.push('/profile'),
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF1E40AF),
              child: Icon(Icons.person, size: 18, color: Colors.white),
            ),
          ),
        ),
      ],
      shape: const Border(bottom: BorderSide(color: Color(0xFFF1F5F9), width: 1)),
    );
  }

  Widget _buildUserHeader(UserProfile profile) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 26,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=alex'),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Good morning, Alex 👋",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(LucideIcons.globe, size: 14, color: Color(0xFF3B82F6)),
                const SizedBox(width: 4),
                Text("Target: Junior Flutter Developer",
                  style: TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]
          ),
          child: Stack(
            children: [
              const Icon(LucideIcons.bell, size: 20, color: Color(0xFF64748B)),
              Positioned(
                right: 1,
                top: 1,
                child: Container(width: 7, height: 7, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5))),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildProfileCompletionCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(LucideIcons.checkCircle2, size: 16, color: Color(0xFF64748B)),
              const SizedBox(width: 8),
              const Text("Profile 85% Complete",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF475569))),
              const Spacer(),
              ElevatedButton(
                onPressed: () => context.push('/resume-scan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E40AF),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  minimumSize: const Size(0, 32),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text("Add Resume (+15%)", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
              )
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.85,
              minHeight: 6,
              backgroundColor: Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E40AF)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadinessScoreCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Career Readiness Score",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  const SizedBox(height: 2),
                  Text("Benchmark against hiring standards",
                    style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(14)),
                child: const Row(
                  children: [
                    CircleAvatar(radius: 3, backgroundColor: Color(0xFF22C55E)),
                    SizedBox(width: 6),
                    Text("Ready for Junior Roles",
                      style: TextStyle(fontSize: 10, color: Color(0xFF166534), fontWeight: FontWeight.w800)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  CircularPercentIndicator(
                    radius: 50.0,
                    lineWidth: 10.0,
                    percent: 0.78,
                    circularStrokeCap: CircularStrokeCap.round,
                    progressColor: const Color(0xFF3B82F6),
                    backgroundColor: const Color(0xFFF1F5F9),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("78/100",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                      Text("TOP 22%",
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8))),
                    ],
                  )
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    _buildScoreBar("Technical Skills", 0.84, "84%", const Color(0xFF1E40AF)),
                    const SizedBox(height: 14),
                    _buildScoreBar("CV Optimization", 0.70, "70%", const Color(0xFF3B82F6)),
                    const SizedBox(height: 14),
                    _buildScoreBar("Interview Practice", 0.65, "65%", const Color(0xFF475569)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                const Icon(LucideIcons.sparkles, size: 16, color: Color(0xFF3B82F6)),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text("AI Diagnostic: 2 skill gaps blocking you from Mid-Level Tier.",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1E40AF))),
                ),
                const Icon(Icons.chevron_right, size: 18, color: Color(0xFF3B82F6)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildScoreBar(String label, double val, String percent, Color color) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
            Text(percent, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: color)),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: val,
            minHeight: 5,
            backgroundColor: const Color(0xFFF1F5F9),
            valueColor: AlwaysStoppedAnimation<Color>(color)
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
        Text(subtitle, style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildToolsGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.35,
      children: [
        _buildToolCard("Skill Assessment", "Take Diagnostic ->", LucideIcons.checkSquare, const Color(0xFF22C55E), true, null),
        _buildToolCard("CV Analysis", "ATS Score: 74%", LucideIcons.frame, null, false, "ATS"),
        _buildToolCard("Mock Interview", "1 Session Completed", LucideIcons.mic, null, false, null, isCheck: true),
        _buildToolCard("Career Analysis", "4 Job Matches", LucideIcons.trendingUp, const Color(0xFFEF4444), true, null),
      ],
    );
  }

  Widget _buildToolCard(String title, String sub, IconData icon, Color? dotColor, bool showDot, String? badge, {bool isCheck = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 18, color: const Color(0xFF1E40AF))
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(6)),
                  child: Text(badge, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF64748B)))
                ),
              if (showDot && dotColor != null) CircleAvatar(radius: 3.5, backgroundColor: dotColor),
              if (isCheck) const Icon(LucideIcons.checkCircle, size: 16, color: Color(0xFF22C55E)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              const SizedBox(height: 4),
              Text(sub, style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: sub.contains('->') || sub.contains('Matches') ? const Color(0xFF1E40AF) : Color(0xFF94A3B8)
              )),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActiveRoadmapSection(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Icon(LucideIcons.gitPullRequest, size: 18, color: Color(0xFF1E40AF)),
                SizedBox(width: 8),
                Text("Active Roadmap", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              ],
            ),
            Text("Phase 2 of 4", style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFDBEAFE)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("IN PROGRESS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF), letterSpacing: 0.8)),
                  Text("3 / 5 tasks done", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
                ],
              ),
              const SizedBox(height: 10),
              const Text("State Management & Riverpod", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              const SizedBox(height: 6),
              Text("Mastering providers, async notifiers & code generation",
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B), height: 1.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const LinearProgressIndicator(
                  value: 0.6,
                  minHeight: 7,
                  backgroundColor: Color(0xFFDBEAFE),
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E40AF))
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("60% completed", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
                  GestureDetector(
                    onTap: () => context.push('/roadmap'),
                    child: const Row(
                      children: [
                        Text("Continue Learning", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                        const SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 14, color: Color(0xFF1E40AF)),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildNextActionsList() {
    return Column(
      children: [
        _buildActionItem("Flutter Widget Lifecycle Questi...", "Practice", "15 mins", LucideIcons.fileText, const Color(0xFFEFF6FF), const Color(0xFF3B82F6), true),
        const SizedBox(height: 12),
        _buildActionItem("Add FastAPI Project Keywords", "CV Boost", "+8% ATS", LucideIcons.layout, const Color(0xFFF0FDF4), const Color(0xFF22C55E), false),
      ],
    );
  }

  Widget _buildActionItem(String title, String tag, String meta, IconData icon, Color tagBg, Color tagColor, bool isPlay) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9))
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, size: 22, color: const Color(0xFF1E40AF))
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(8)),
                      child: Text(tag, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: tagColor))
                    ),
                    const SizedBox(width: 10),
                    Icon(isPlay ? LucideIcons.clock : LucideIcons.trendingUp, size: 13, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 5),
                    Text(meta, style: TextStyle(fontSize: 10, color: Color(0xFF64748B), fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), shape: BoxShape.circle),
            child: Icon(isPlay ? Icons.play_arrow_rounded : Icons.arrow_forward_rounded, size: 18, color: const Color(0xFF1E40AF)),
          )
        ],
      ),
    );
  }

  Widget _buildCoachCTA() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E40AF),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF1E40AF).withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: const Icon(LucideIcons.briefcase, color: Colors.white, size: 22)
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ready to rehearse...", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(height: 2),
                Text("Start a 5-minute Flutter I...", style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1E40AF),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
            ),
            child: const Text("Talk to Coach", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
          )
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(top: BorderSide(color: Color(0xFFF1F5F9), width: 1.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(LucideIcons.home, "Home", true, () => context.go('/home')),
          _buildNavItem(LucideIcons.gitPullRequest, "Roadmap", false, () => context.push('/roadmap')),
          _buildNavItem(LucideIcons.sparkles, "AI Coach", false, () {}),
          _buildNavItem(LucideIcons.barChart2, "Progress", false, () {}),
          _buildNavItem(LucideIcons.user, "Profile", false, () => context.push('/profile')),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8), size: 24),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(
            color: active ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8),
            fontSize: 10,
            fontWeight: active ? FontWeight.w800 : FontWeight.w700
          )),
        ],
      ),
    );
  }
}
