import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildQuickStats(),
            const SizedBox(height: 32),
            _buildSettingsSection(
              title: "PREFERENCES & LOCALIZATION",
              items: [
                _buildSettingsTile(
                  icon: LucideIcons.languages,
                  title: "Language / اللغة",
                  subtitle: "English (US) • العربية ready",
                  trailing: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("EN", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 12)),
                      SizedBox(width: 4),
                      Icon(LucideIcons.repeat, size: 14, color: Color(0xFF1E40AF)),
                    ],
                  ),
                ),
                _buildSettingsTile(
                  icon: LucideIcons.moon,
                  title: "App Theme",
                  subtitle: "Light mode active",
                  trailing: Switch(
                    value: false,
                    onChanged: (v) {},
                    activeColor: const Color(0xFF1E40AF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              title: "CAREER & LEARNING PATH",
              items: [
                _buildSettingsTile(
                  icon: LucideIcons.banknote,
                  title: "Target Salary & Level",
                  subtitle: "SAR 9,000 - 12,000 / mo",
                  onTap: () {},
                ),
                _buildSettingsTile(
                  icon: LucideIcons.clock,
                  title: "Weekly Study Goal",
                  subtitle: "5.0 hours / week",
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
                    child: const Text("Active", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
                  ),
                  onTap: () {},
                ),
                _buildSettingsTile(
                  icon: LucideIcons.bell,
                  title: "Notification Channels",
                  subtitle: "Push alerts & weekly recap",
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              title: "PRIVACY & CREDENTIALS",
              items: [
                _buildSettingsTile(
                  icon: LucideIcons.shieldCheck,
                  title: "CV Vault Security",
                  subtitle: "AES-256 Cloud Encryption",
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)),
                    child: const Text("Protected", style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w800, fontSize: 10)),
                  ),
                ),
                _buildSettingsTile(
                  icon: LucideIcons.download,
                  title: "Export Career Dossier",
                  subtitle: "PDF / JSON ATS Format",
                  trailing: const Icon(LucideIcons.arrowUpRight, size: 18, color: Color(0xFF64748B)),
                  onTap: () {},
                ),
                _buildSettingsTile(
                  icon: LucideIcons.trash2,
                  title: "Offline Cache",
                  subtitle: "38.4 MB cached",
                  trailing: const Text("Clear", style: TextStyle(color: Color(0xFF3B82F6), fontWeight: FontWeight.w800, fontSize: 12)),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              title: "SUPPORT & LEGAL",
              items: [
                _buildSettingsTile(
                  icon: LucideIcons.helpCircle,
                  title: "Help Center & Mentorship FAQ",
                  subtitle: "Student guides & AI coaching tips",
                  onTap: () {},
                ),
                _buildSettingsTile(
                  icon: LucideIcons.fileText,
                  title: "Terms & Fair Interview Policy",
                  subtitle: "Enterprise compliance v2.4",
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 32),
            _buildLogoutButton(context),
            const SizedBox(height: 24),
            _buildVersionInfo(),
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
        IconButton(icon: const Icon(LucideIcons.bell, color: Color(0xFF64748B), size: 22), onPressed: () {}),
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

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=alex'),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle),
                    child: const Icon(LucideIcons.camera, color: Colors.white, size: 14),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(10)),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(LucideIcons.checkCircle2, size: 12, color: Color(0xFF22C55E)),
                          SizedBox(width: 4),
                          Text("82% Job Ready", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Text("Alex Chen", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                        SizedBox(width: 6),
                        Icon(Icons.verified, size: 18, color: Color(0xFF3B82F6)),
                      ],
                    ),
                    const Text("King Saud University • CS '25", style: TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
            child: const Row(
              children: [
                Icon(LucideIcons.layout, size: 18, color: Color(0xFF1E40AF)),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("TARGET GOAL", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
                      Text("Junior Flutter Engineer", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: Color(0xFF64748B)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(LucideIcons.userPlus, size: 16),
              label: const Text("Edit Profile & CV", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEEF2FF),
                foregroundColor: const Color(0xFF1E40AF),
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        _buildStatCard(LucideIcons.checkCircle2, "26", "Tasks Done"),
        const SizedBox(width: 12),
        _buildStatCard(LucideIcons.fileText, "12", "Assessments"),
        const SizedBox(width: 12),
        _buildStatCard(LucideIcons.mic, "4", "Mock Drills"),
      ],
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: const Color(0xFF1E40AF)),
            ),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFF1F5F9)),
          ),
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 20, color: const Color(0xFF1E40AF)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            trailing ?? const Icon(Icons.chevron_right, size: 20, color: Color(0xFFCBD5E1)),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(LucideIcons.logOut, size: 18),
        label: const Text("Log Out of CareerAI", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFE4E6),
          foregroundColor: const Color(0xFF991B1B),
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }

  Widget _buildVersionInfo() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LucideIcons.zap, size: 14, color: Color(0xFF94A3B8)),
            const SizedBox(width: 6),
            const Text("CareerAI Mobile v2.4.0", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF94A3B8))),
          ],
        ),
        const SizedBox(height: 4),
        const Text("Enterprise Ready • Riyadh Node #4", style: TextStyle(fontSize: 10, color: Color(0xFFCBD5E1), fontWeight: FontWeight.w600)),
      ],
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
          _buildNavItem(LucideIcons.sparkles, "AI Coach", false, () => context.go('/ai-coach')),
          _buildNavItem(LucideIcons.barChart2, "Progress", false, () => context.go('/progress')),
          _buildNavItem(LucideIcons.user, "Profile", true, () {}),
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
