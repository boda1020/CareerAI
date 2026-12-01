import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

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
            _buildTopStatus(),
            const SizedBox(height: 16),
            _buildFilters(),
            const SizedBox(height: 24),
            _buildSectionHeader("TODAY", "New updates"),
            const SizedBox(height: 12),
            _buildNotificationCard(
              icon: LucideIcons.sparkles,
              iconColor: Colors.white,
              iconBg: const Color(0xFF1E40AF),
              title: "CV Analysis Ready",
              description: "Your updated resume has been benchmarked. Your score improved to...",
              time: "10m ago",
              isUnread: true,
              badgeText: "+12% ATS Rank",
              badgeIcon: LucideIcons.trendingUp,
              actionText: "View Analysis",
              onAction: () {},
            ),
            const SizedBox(height: 16),
            _buildNotificationCard(
              icon: LucideIcons.flag,
              iconColor: const Color(0xFF1E40AF),
              iconBg: const Color(0xFFDBEAFE),
              title: "Roadmap Milestone U...",
              description: "Phase 2: Riverpod 2.0 & AsyncNotifier module is now available for practice.",
              time: "2h ago",
              isUnread: true,
              metaText: "4 Drills Ready",
              metaIcon: LucideIcons.lock,
              actionText: "Start Phase",
              onAction: () {},
            ),
            const SizedBox(height: 32),
            _buildSectionHeader("EARLIER THIS WEEK", "Archived"),
            const SizedBox(height: 12),
            _buildNotificationCard(
              icon: LucideIcons.mic,
              iconColor: Colors.white,
              iconBg: const Color(0xFF166534),
              title: "Mock Interview Evalua...",
              description: "Coach Elena completed diagnostic on your Behavioral Drill session.",
              time: "Yesterday",
              isUnread: false,
              badgeText: "Diagnostic Complete • 8.5/10",
              actionText: "Read Feedback",
              isLink: true,
              onAction: () {},
            ),
            const SizedBox(height: 16),
            _buildNotificationCard(
              icon: LucideIcons.flame,
              iconColor: const Color(0xFF1E40AF),
              iconBg: const Color(0xFFE0E7FF),
              title: "Daily Learning Streak",
              description: "Keep your 5-day streak active! Spend 10 minutes on Widget Lifecycle questions.",
              time: "3 days ago",
              isUnread: false,
              metaText: "~10 min drill",
              metaIcon: LucideIcons.clock,
              actionText: "Continue Streak",
              isLink: true,
              onAction: () {},
            ),
            const SizedBox(height: 40),
            _buildFooter(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
        onPressed: () => context.pop(),
      ),
      title: const Text('14 — Notifications',
        style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 16)),
      actions: [
        IconButton(icon: const Icon(LucideIcons.info, size: 20, color: Color(0xFF64748B)), onPressed: () {}),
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

  Widget _buildTopStatus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle)),
            const SizedBox(width: 8),
            const Text("2 unread alerts", style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 13)),
          ],
        ),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(LucideIcons.checkCheck, size: 14, color: Color(0xFF1E40AF)),
          label: const Text("Mark all as read", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 12)),
          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
        )
      ],
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          _buildFilterItem("All", "4", true),
          _buildFilterItem("Roadmap", "2", false),
          _buildFilterItem("Interviews", "1", false),
          _buildFilterItem("AI Coach", "1", false),
        ],
      ),
    );
  }

  Widget _buildFilterItem(String label, String count, bool active) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: active ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))] : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: TextStyle(fontSize: 11, fontWeight: active ? FontWeight.w800 : FontWeight.w600, color: active ? const Color(0xFF1E293B) : const Color(0xFF64748B))),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(color: active ? const Color(0xFF1E40AF) : const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(6)),
              child: Text(count, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: active ? Colors.white : const Color(0xFF64748B))),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E293B), letterSpacing: 0.5)),
        Text(status, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF94A3B8))),
      ],
    );
  }

  Widget _buildNotificationCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String description,
    required String time,
    required bool isUnread,
    String? badgeText,
    IconData? badgeIcon,
    String? metaText,
    IconData? metaIcon,
    required String actionText,
    required VoidCallback onAction,
    bool isLink = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1E293B)))),
                        if (isUnread) Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle)),
                        const SizedBox(width: 8),
                        Text(time, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(description, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (badgeText != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      if (badgeIcon != null) ...[Icon(badgeIcon, size: 12, color: const Color(0xFF1E40AF)), const SizedBox(width: 6)],
                      if (badgeIcon == null) Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF22C55E), shape: BoxShape.circle)),
                      if (badgeIcon == null) const SizedBox(width: 6),
                      Text(badgeText, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
                    ],
                  ),
                ),
              if (metaText != null)
                Row(
                  children: [
                    Icon(metaIcon ?? LucideIcons.info, size: 12, color: const Color(0xFF64748B)),
                    const SizedBox(width: 6),
                    Text(metaText, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
                  ],
                ),
              const Spacer(),
              if (!isLink)
                ElevatedButton(
                  onPressed: onAction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E40AF),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Row(
                    children: [
                      Text(actionText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward_rounded, size: 14),
                    ],
                  ),
                ),
              if (isLink)
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                  child: Row(
                    children: [
                      Text(actionText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right, size: 14, color: Color(0xFF1E40AF)),
                    ],
                  ),
                ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(LucideIcons.checkCircle2, size: 16, color: Color(0xFF94A3B8)),
              const SizedBox(width: 8),
              const Text("You're all caught up with your notifications", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF94A3B8))),
            ],
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(LucideIcons.sliders, size: 16, color: Color(0xFF1E40AF)),
            label: const Text("Notification Settings", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
          )
        ],
      ),
    );
  }
}
