import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class CareerExplorationScreen extends StatelessWidget {
  const CareerExplorationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildSearchAndFilters(),
            const SizedBox(height: 20),
            _buildFeaturedRoleCard(),
            const SizedBox(height: 32),
            _buildSectionHeader(),
            const SizedBox(height: 16),
            _buildOpportunityCard(
              title: "Junior Full-Stack Developer (FastAPI + Re...",
              category: "Software & Web",
              salary: "\$70,000 - \$90,000 / yr",
              tags: ["Python", "React.js", "PostgreSQL", "+2 more"],
              experience: "0-1 yr exp",
              postings: "18 active postings",
              icon: LucideIcons.code2,
              iconColor: const Color(0xFF1E40AF),
            ),
            const SizedBox(height: 12),
            _buildOpportunityCard(
              title: "Mobile QA & Test Automation Specialist",
              category: "Quality Assurance",
              salary: "\$60,000 - \$78,000 / yr",
              tags: ["Appium", "Jest", "CI Pipelines"],
              experience: "0-2 yrs exp",
              postings: "12 active postings",
              icon: LucideIcons.checkSquare,
              iconColor: const Color(0xFF1E40AF),
            ),
            const SizedBox(height: 12),
            _buildOpportunityCard(
              title: "Junior Cloud & DevOps Associate",
              category: "Infrastructure & Operations",
              salary: "\$72,000 - \$92,000 / yr",
              tags: ["Docker", "AWS Basics", "Linux"],
              experience: "1-2 yrs exp",
              postings: "24 active postings",
              icon: LucideIcons.cloud,
              iconColor: const Color(0xFF1E40AF),
              match: "72%",
            ),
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
            const Text('CareerAI',
              style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(width: 4),
            const Text('Brand Logo',
              style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w500, fontSize: 11)),
          ],
        ),
      ),
      title: const Text('Home',
        style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 16)),
      actions: [
        IconButton(
          icon: const Icon(LucideIcons.bell, color: Color(0xFF64748B), size: 22),
          onPressed: () {},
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

  Widget _buildSearchAndFilters() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Row(
                  children: [
                    Icon(LucideIcons.search, size: 18, color: Color(0xFF94A3B8)),
                    SizedBox(width: 12),
                    Text("Search roles, e.g. Mobile, Backend",
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Icon(LucideIcons.slidersHorizontal, size: 20, color: Color(0xFF1E293B)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildCategoryChip("All Roles", true),
              _buildCategoryChip("Mobile Dev", false),
              _buildCategoryChip("Backend / Cloud", false),
              _buildCategoryChip("AI & Data", false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String label, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF1E40AF) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? const Color(0xFF1E40AF) : const Color(0xFFE2E8F0)),
      ),
      child: Text(label,
        style: TextStyle(color: active ? Colors.white : const Color(0xFF64748B), fontWeight: FontWeight.w700, fontSize: 13)),
    );
  }

  Widget _buildFeaturedRoleCard() {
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(14)),
                child: const Row(
                  children: [
                    Icon(LucideIcons.sparkles, size: 14, color: Color(0xFF22C55E)),
                    SizedBox(width: 6),
                    Text("94% AI Match based on your profile",
                      style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
                  ],
                ),
              ),
              const Icon(LucideIcons.bookmark, size: 20, color: Color(0xFF1E293B)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(6)),
                child: const Text("High Demand", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 10)),
              ),
              const SizedBox(width: 8),
              const Text("• Updated today", style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w600, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 12),
          const Text("Junior Flutter Engineer",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          const Text("Cross-Platform Software Engineering",
            style: TextStyle(fontSize: 14, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildInfoBox(LucideIcons.banknote, "Est. Compensation", "\$65,000 - \$85,000", "Entry-level average / yr")),
              const SizedBox(width: 12),
              Expanded(child: _buildInfoBox(LucideIcons.briefcase, "Experience Scope", "0-2 Years", "New Grads & Juniors")),
            ],
          ),
          const SizedBox(height: 24),
          const Text("ROLE OVERVIEW", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
          const SizedBox(height: 8),
          const Text(
            "Build multi-platform responsive applications for iOS and Android using Flutter framework and modern architecture patterns. Perfect transition for learners with strong Dart and mobile lifecycle fundamentals.",
            style: TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.5, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("KEY SKILLS MATCH", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
              Text("4 of 5 acquired", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              _buildSkillBadge("Flutter", true),
              _buildSkillBadge("Dart", true),
              _buildSkillBadge("State Management", true),
              _buildSkillBadge("REST APIs", true),
              _buildSkillBadge("Git", false),
            ],
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(LucideIcons.flag, size: 18),
              label: const Text("Set as Active Career Goal", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E40AF),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoBox(IconData icon, String label, String val, String sub) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: const Color(0xFF64748B)),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 8),
          Text(val, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          Text(sub, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Color(0xFF94A3B8))),
        ],
      ),
    );
  }

  Widget _buildSkillBadge(String name, bool matched) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: matched ? const Color(0xFFEFF6FF) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(matched ? Icons.check_circle : Icons.circle_outlined, size: 14, color: matched ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8)),
          const SizedBox(width: 6),
          Text(name, style: TextStyle(color: matched ? const Color(0xFF1E40AF) : const Color(0xFF64748B), fontWeight: FontWeight.w700, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            Text("Career Opportunities", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            SizedBox(width: 8),
            Text("3 found", style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
          ],
        ),
        Row(
          children: [
            const Text("Sort by Match", style: TextStyle(fontSize: 12, color: Color(0xFF1E40AF), fontWeight: FontWeight.w700)),
            const Icon(Icons.keyboard_arrow_down, size: 16, color: Color(0xFF1E40AF)),
          ],
        ),
      ],
    );
  }

  Widget _buildOpportunityCard({required String title, required String category, required String salary, required List<String> tags, required String experience, required String postings, required IconData icon, required Color iconColor, String? match}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, size: 24, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category, style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                    const SizedBox(height: 4),
                    Text(salary, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
                  ],
                ),
              ),
              if (match != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.zap, size: 10, color: Color(0xFF3B82F6)),
                      const SizedBox(width: 4),
                      Text(match, style: const TextStyle(color: Color(0xFF3B82F6), fontWeight: FontWeight.w800, fontSize: 10)),
                    ],
                  ),
                )
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFF1F5F9))),
              child: Text(t, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
            )).toList(),
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF1F5F9), height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.clock, size: 14, color: Color(0xFF94A3B8)),
                  const SizedBox(width: 6),
                  Text("$experience • $postings", style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: Color(0xFFF8FAFC), shape: BoxShape.circle),
                child: const Icon(Icons.chevron_right, size: 16, color: Color(0xFF1E40AF)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 85,
      padding: const EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF1F5F9), width: 1.5)),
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
          Text(label, style: TextStyle(color: active ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8), fontSize: 10, fontWeight: active ? FontWeight.w800 : FontWeight.w700)),
        ],
      ),
    );
  }
}
