import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/percent_indicator.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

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
            const SizedBox(height: 20),
            _buildHeaderSection(),
            const SizedBox(height: 24),
            _buildReadinessCard(),
            const SizedBox(height: 32),
            _buildSectionHeader("Pillar Performance", "4 Active Pillars"),
            const SizedBox(height: 16),
            _buildPillarGrid(),
            const SizedBox(height: 32),
            _buildSectionHeader("Skill Proficiencies", null, icon: LucideIcons.sliders),
            const SizedBox(height: 16),
            _buildSkillProficiencies(),
            const SizedBox(height: 32),
            _buildSectionHeader("Mastery Badges", "2 / 3 Earned", action: "View All"),
            const SizedBox(height: 16),
            _buildBadgesRow(),
            const SizedBox(height: 32),
            _buildSectionHeader("Recent Assessments", null, action: "Filter", actionIcon: LucideIcons.filter),
            const SizedBox(height: 16),
            _buildRecentAssessments(),
            const SizedBox(height: 24),
            _buildNextLevelCard(),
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

  Widget _buildHeaderSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("ANALYTICS & TRAJECTORY", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
            Text("Progress Insights", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
          child: const Row(
            children: [
              Icon(LucideIcons.refreshCw, size: 12, color: Color(0xFF3B82F6)),
              SizedBox(width: 6),
              Text("Live Sync", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildReadinessCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20, offset: const Offset(0, 10))],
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
                  const Text("Career Readiness Index", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text("82%", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(10)),
                        child: const Row(
                          children: [
                            Icon(LucideIcons.trendingUp, size: 12, color: Color(0xFF22C55E)),
                            SizedBox(width: 4),
                            Text("+14%", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Text("vs. last 30-day assessment", style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
                ],
              ),
              CircularPercentIndicator(
                radius: 35.0, lineWidth: 8.0, percent: 0.82,
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: const Color(0xFF1E40AF),
                backgroundColor: const Color(0xFFF1F5F9),
                center: const Text("A", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF))),
              )
            ],
          ),
          const SizedBox(height: 32),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("6-Week Growth Trajectory", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
              Text("Benchmark: 80%", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
            ],
          ),
          const SizedBox(height: 16),
          // Simplified Graph Placeholder
          SizedBox(
            height: 80,
            width: double.infinity,
            child: CustomPaint(painter: _ChartPainter()),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("W1 (45%)", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
              Text("W2", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
              Text("W3", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
              Text("W4", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
              Text("W5", style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
              Text("W6 (82%)", style: TextStyle(fontSize: 10, color: Color(0xFF1E40AF), fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9))),
            child: Row(
              children: [
                const Icon(LucideIcons.checkCircle2, size: 20, color: Color(0xFF3B82F6)),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Junior Developer Readiness", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                      Text("Target projected by Oct 20, 2025", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
                  child: const Text("On Track", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 9)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String? badge, {IconData? icon, String? action, IconData? actionIcon}) {
    return Row(
      children: [
        if (icon != null) ...[Icon(icon, size: 18, color: const Color(0xFF1E40AF)), const SizedBox(width: 8)],
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
        const SizedBox(width: 10),
        if (badge != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
            child: Text(badge, style: const TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
          ),
        const Spacer(),
        if (action != null)
          TextButton.icon(
            onPressed: () {},
            icon: actionIcon != null ? Icon(actionIcon, size: 14, color: const Color(0xFF64748B)) : const SizedBox.shrink(),
            label: Text(action, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF3B82F6))),
            style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
          )
      ],
    );
  }

  Widget _buildPillarGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.4,
      children: [
        _buildPillarCard(LucideIcons.layout, "Tech Skills", "84%", "+6%", const Color(0xFF3B82F6), 0.84),
        _buildPillarCard(LucideIcons.fileText, "CV Impact", "74%", "+18%", const Color(0xFF3B82F6), 0.74),
        _buildPillarCard(LucideIcons.users, "Mock Interview", "78%", "Avg Score", const Color(0xFF3B82F6), 0.78),
        _buildPillarCard(LucideIcons.gitPullRequest, "Roadmap Done", "52%", "26 / 50 Tasks", const Color(0xFF22C55E), 0.52),
      ],
    );
  }

  Widget _buildPillarCard(IconData icon, String label, String val, String meta, Color col, double pct) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)), child: Icon(icon, size: 16, color: const Color(0xFF1E40AF))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: col == const Color(0xFF22C55E) ? const Color(0xFFF1F5F9) : const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
                child: Text(meta, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: col == const Color(0xFF22C55E) ? const Color(0xFF64748B) : const Color(0xFF166534))),
              ),
            ],
          ),
          const Spacer(),
          Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF64748B))),
          const SizedBox(height: 8),
          ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: pct, minHeight: 4, backgroundColor: const Color(0xFFF1F5F9), valueColor: AlwaysStoppedAnimation<Color>(col))),
        ],
      ),
    );
  }

  Widget _buildSkillProficiencies() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        children: [
          const Text("Evaluated via quizzes & portfolio code audits", style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),
          _buildSkillRow("Dart & Flutter Architecture", "Advanced", "92%", const Color(0xFF166534), 0.92),
          const SizedBox(height: 16),
          _buildSkillRow("REST APIs & Data Handling", "Proficient", "88%", const Color(0xFF1E40AF), 0.88),
          const SizedBox(height: 16),
          _buildSkillRow("State Management (Riverpod)", "In Progress", "66%", const Color(0xFF3B82F6), 0.66),
          const SizedBox(height: 16),
          _buildSkillRow("Unit & Widget Testing", "Needs Practice", "45%", const Color(0xFF991B1B), 0.45),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                const Icon(LucideIcons.navigation, size: 16, color: Color(0xFF3B82F6)),
                const SizedBox(width: 10),
                const Expanded(child: Text("Practice recommended for Testing", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1E40AF)))),
                ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E40AF), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), minimumSize: Size.zero, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: const Text("Start (8m)", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSkillRow(String label, String status, String val, Color col, double pct) {
    return Column(
      children: [
        Row(
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: col, shape: BoxShape.circle)),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1E293B)))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(6)),
              child: Text(status, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
            ),
            const SizedBox(width: 8),
            Text(val, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: pct, minHeight: 6, backgroundColor: const Color(0xFFF1F5F9), valueColor: AlwaysStoppedAnimation<Color>(col))),
      ],
    );
  }

  Widget _buildBadgesRow() {
    return Row(
      children: [
        Expanded(child: _buildBadgeCard(LucideIcons.layout, "Flutter UI Pioneer", "Unlocked Sep 28", const Color(0xFF22C55E))),
        const SizedBox(width: 16),
        Expanded(child: _buildBadgeCard(LucideIcons.zap, "Algorithm Striker", "Unlocked Oct 02", const Color(0xFF22C55E))),
      ],
    );
  }

  Widget _buildBadgeCard(IconData icon, String title, String date, Color statusCol) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)), child: Icon(icon, size: 24, color: const Color(0xFF1E40AF))),
              Container(padding: const EdgeInsets.all(2), decoration: const BoxDecoration(color: Color(0xFF166534), shape: BoxShape.circle), child: const Icon(Icons.check, size: 10, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          const Text("Completed", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
          const SizedBox(height: 4),
          Text(date, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildRecentAssessments() {
    return Column(
      children: [
        _buildAssessmentItem(LucideIcons.layout, "State Management Diagnostic", "Yesterday • Quiz", "Passed", "90%", "+8 pts"),
        const SizedBox(height: 12),
        _buildAssessmentItem(LucideIcons.mic, "Junior Behavioral Drill", "3 days ago • AI Mock", "Strong", "85%", "+12 pts"),
        const SizedBox(height: 12),
        _buildAssessmentItem(LucideIcons.fileText, "CV Parsing Pass #2", "Oct 4 • ATS Scanner", "Solid", "74%", "+14 pts"),
      ],
    );
  }

  Widget _buildAssessmentItem(IconData icon, String title, String sub, String status, String score, String pts) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)), child: Icon(icon, size: 20, color: const Color(0xFF1E40AF))),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                Text.rich(TextSpan(text: sub, style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500), children: [
                  const TextSpan(text: " • "),
                  TextSpan(text: status, style: const TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700)),
                ])),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(score, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
              Text(pts, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF22C55E))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildNextLevelCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E40AF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ready for the Next Level?", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                SizedBox(height: 4),
                Text("Complete 1 quick drill to push index to 85%.", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF1E40AF), padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text("Drill Now", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13))),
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
          _buildNavItem(LucideIcons.sparkles, "AI Coach", false, () => context.go('/ai_coach')),
          _buildNavItem(LucideIcons.barChart2, "Progress", true, () {}),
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

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF3B82F6).withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = const Color(0xFF1E40AF)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.5, size.width, size.height * 0.1);

    final fillPath = Path()
      ..moveTo(0, size.height * 0.7)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.5, size.width, size.height * 0.1)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, paint);
    canvas.drawPath(path, linePaint);

    // End point circle
    canvas.drawCircle(Offset(size.width, size.height * 0.1), 5, Paint()..color = const Color(0xFF1E40AF));
    canvas.drawCircle(Offset(size.width, size.height * 0.1), 3, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
