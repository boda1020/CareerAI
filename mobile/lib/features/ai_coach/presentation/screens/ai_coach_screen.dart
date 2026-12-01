import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class Ai_coachScreen extends StatelessWidget {
  const Ai_coachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          _buildMentorHeader(),
          _buildTrackSelector(),
          const SizedBox(height: 12),
          _buildSuggestionChips(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildTimestamp("Today • 10:24 AM"),
                const SizedBox(height: 20),
                _buildUserMessage("I scored 74 on my CV analysis. Which skill should I prioritize to reach 85 before applying to junior roles?"),
                const SizedBox(height: 24),
                _buildAiResponse(),
              ],
            ),
          ),
          _buildChatInput(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          decoration: BoxDecoration(color: const Color(0xFF1E40AF), borderRadius: BorderRadius.circular(8)),
          child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 18),
        ),
      ),
      titleSpacing: 0,
      title: const Text('CareerAI',
        style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 18)),
      actions: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            IconButton(
              icon: const Icon(LucideIcons.bell, color: Color(0xFF64748B), size: 22),
              onPressed: () {},
            ),
            Positioned(
              right: 14, top: 14,
              child: Container(width: 8, height: 8, decoration: BoxDecoration(color: const Color(0xFF3B82F6), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))),
            )
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(right: 16, left: 4),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFF1E40AF),
            child: Icon(Icons.person, size: 18, color: Colors.white),
          ),
        ),
      ],
      shape: const Border(bottom: BorderSide(color: Color(0xFFF1F5F9), width: 1)),
    );
  }

  Widget _buildMentorHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
            child: const Icon(LucideIcons.bot, color: Color(0xFF1E40AF), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text("Senior Tech Mentor", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1E293B))),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(6)),
                      child: const Text("GPT-4o", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF22C55E), shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text("Online • Career Engine Active", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.history, color: Color(0xFF64748B), size: 20),
            onPressed: () {},
          )
        ],
      ),
    );
  }

  Widget _buildTrackSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const Icon(LucideIcons.briefcase, size: 14, color: Color(0xFF1E40AF)),
          const SizedBox(width: 8),
          const Expanded(
            child: Text("Track: Junior Flutter Developer • Alex Chen",
              style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 11)),
          ),
          const Text("Switch", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 11, decoration: TextDecoration.underline)),
        ],
      ),
    );
  }

  Widget _buildSuggestionChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildChip(LucideIcons.helpCircle, "Riverpod vs Bloc in interviews?"),
          const SizedBox(width: 10),
          _buildChip(LucideIcons.fileText, "Review my CV keywords"),
        ],
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF1E40AF)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
        ],
      ),
    );
  }

  Widget _buildTimestamp(String text) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
        child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF1E40AF),
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(text, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600, height: 1.5)),
            const SizedBox(height: 8),
            const Text("10:25 AM ✓✓", style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _buildAiResponse() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFF1E40AF), borderRadius: BorderRadius.circular(10)),
              child: const Icon(LucideIcons.sparkles, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 12),
            const Text("Diagnostic Breakdown", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(10)),
              child: const Row(
                children: [
                  Icon(LucideIcons.trendingUp, size: 12, color: Color(0xFF22C55E)),
                  SizedBox(width: 4),
                  Text("+11 pts target", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF1F5F9)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Here are your 2 highest-leverage actions based on recent job post scans in Saudi tech hubs:",
                style: TextStyle(fontSize: 12, color: Color(0xFF475569), fontWeight: FontWeight.w500, height: 1.5)),
              const SizedBox(height: 20),
              _buildAiStep("1", "Add Riverpod 2.0 State Sample", "68% of regional recruiter queries explicitly filter for modern state architecture. Adding 1 production-style repository boosts your ATS match by +6%."),
              const SizedBox(height: 16),
              _buildAiStep("2", "Quantify Capstone Metrics", "Replace passive descriptions with measurable outcomes: e.g., \"Reduced app frame drop by 35% using client-side caching & memoized render passes.\""),
              const SizedBox(height: 20),
              _buildRoadmapCard(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text("Was this helpful?", style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w700)),
                  const Spacer(),
                  const Icon(LucideIcons.thumbsUp, size: 16, color: Color(0xFF64748B)),
                  const SizedBox(width: 16),
                  const Icon(LucideIcons.thumbsDown, size: 16, color: Color(0xFF64748B)),
                  const SizedBox(width: 16),
                  const Icon(LucideIcons.copy, size: 16, color: Color(0xFF64748B)),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text("AI Coach • 10:25 AM", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildAiStep(String num, String title, String sub) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24, height: 24,
          decoration: BoxDecoration(color: const Color(0xFFEFF6FF), shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(num, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF))),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              const SizedBox(height: 4),
              Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRoadmapCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEFF6FF)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFF1E40AF), borderRadius: BorderRadius.circular(12)),
                child: const Icon(LucideIcons.layout, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("NEXT ROADMAP STEP", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF3B82F6), letterSpacing: 0.5)),
                    Text("AsyncNotifier Mastery Drill", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(10)),
                child: const Column(
                  children: [
                    Text("15", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF))),
                    Text("min", style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          const Text("Interactive code exercise with immediate automated test validation.",
            style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E40AF),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Start Practice", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 16),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFF1F5F9), width: 1.5))),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(Icons.add_circle_outline, color: Color(0xFF64748B)), onPressed: () {}),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(24)),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Ask career coach anything...",
                      hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              IconButton(icon: const Icon(LucideIcons.mic, color: Color(0xFF64748B), size: 20), onPressed: () {}),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle),
                child: const Icon(LucideIcons.send, color: Colors.white, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF22C55E), shape: BoxShape.circle)),
              const SizedBox(width: 6),
              const Text("AI Coach tailors answers using your real-time CV analytics & goals",
                style: TextStyle(fontSize: 9, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 85,
      padding: const EdgeInsets.only(bottom: 20),
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFF1F5F9), width: 1.5))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(LucideIcons.home, "Home", false, () => context.go('/home')),
          _buildNavItem(LucideIcons.gitPullRequest, "Roadmap", false, () => context.go('/roadmap')),
          _buildNavItem(LucideIcons.sparkles, "AI Coach", true, () {}),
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
          Text(label, style: TextStyle(color: active ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8), fontSize: 10, fontWeight: active ? FontWeight.w800 : FontWeight.w700)),
        ],
      ),
    );
  }
}
