import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class CvAnalysisScreen extends ConsumerWidget {
  const CvAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            _buildTopSection(),
            const SizedBox(height: 16),
            _buildFileInfoCard(),
            const SizedBox(height: 24),
            _buildReadinessScoreCard(),
            const SizedBox(height: 24),
            _buildSectionHeader("Verified ATS Strengths", "3 Passed", Color(0xFF22C55E), Color(0xFFF0FDF4)),
            const SizedBox(height: 12),
            _buildStrengthsList(),
            const SizedBox(height: 32),
            _buildSectionHeader("Missing Flutter Stack Skills", "4 Missing", Color(0xFFEF4444), Color(0xFFFEF2F2), extra: "+8 pts available"),
            const SizedBox(height: 12),
            _buildMissingSkillsCard(),
            const SizedBox(height: 32),
            _buildSectionHeader("Rewrite 2 Impact Bullets", "High Priority", Color(0xFF1E40AF), Color(0xFFEFF6FF)),
            const SizedBox(height: 12),
            _buildRewriteCard(),
            const SizedBox(height: 24),
            _buildTopTenCard(),
            const SizedBox(height: 32),
            _buildActionButtons(),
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
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text('10 — Cv Analysis',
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

  Widget _buildTopSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("ATS Diagnostic & Scan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            const SizedBox(height: 4),
            _buildBenchmarkBadge(),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(12)),
          child: const Row(
            children: [
              Icon(LucideIcons.check, size: 12, color: Color(0xFF22C55E)),
              SizedBox(width: 4),
              Text("Scanned", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildBenchmarkBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
      child: const Row(
        children: [
          Icon(LucideIcons.briefcase, size: 12, color: Color(0xFF1E40AF)),
          SizedBox(width: 6),
          Text("Benchmark: Junior Flutter Engineer", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildFileInfoCard() {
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
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
                child: const Icon(LucideIcons.fileText, color: Color(0xFFEF4444), size: 24),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Alex_Chen_Resume_2...", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF1E293B))),
                    Text("1.4 MB • Uploaded 2h ago", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(LucideIcons.refreshCw, size: 12),
                label: const Text("Re-upload", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF1E40AF),
                  side: const BorderSide(color: Color(0xFFDBEAFE)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFF1F5F9)),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(LucideIcons.cloudUpload, size: 14, color: Color(0xFF1E40AF)),
              const SizedBox(width: 8),
              const Text("Compare alternative version (.pdf, .docx)", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
              const Spacer(),
              const Text("Browse", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF), decoration: TextDecoration.underline)),
            ],
          )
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
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ATS Readiness Score", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  Text("Parsed by CareerAI Neural Engine v4.2", style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
                child: const Text("Strong Potential", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
              )
            ],
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              CircularPercentIndicator(
                radius: 45.0, lineWidth: 10.0, percent: 0.74,
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: const Color(0xFF1E40AF),
                backgroundColor: const Color(0xFFF1F5F9),
                center: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("74", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                    Text("/ 100", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8))),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    _buildScoreBar("Structure & Parsing", 0.92, "92%", const Color(0xFF166534)),
                    const SizedBox(height: 14),
                    _buildScoreBar("Keyword Alignment", 0.68, "68%", const Color(0xFF1E40AF)),
                    const SizedBox(height: 14),
                    _buildScoreBar("Measurable Impact", 0.62, "62%", const Color(0xFF991B1B)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(LucideIcons.sparkles, size: 16, color: Color(0xFF3B82F6)),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: "Your CV parses clearly, but lacks ",
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF475569), height: 1.4),
                      children: [
                        TextSpan(text: "quantifiable metric statements", style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                        TextSpan(text: " and misses "),
                        TextSpan(text: "4 core Flutter keywords", style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF991B1B))),
                        TextSpan(text: " favored by screeners."),
                      ]
                    )
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildScoreBar(String label, double val, String pct, Color col) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
            Text(pct, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: col)),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(value: val, minHeight: 5, backgroundColor: const Color(0xFFF1F5F9), valueColor: AlwaysStoppedAnimation<Color>(col)),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String badge, Color badgeCol, Color badgeBg, {String? extra}) {
    return Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
        const Spacer(),
        if (extra != null) Padding(padding: const EdgeInsets.only(right: 8), child: Text(extra, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF1E40AF)))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(10)),
          child: Text(badge, style: TextStyle(color: badgeCol, fontWeight: FontWeight.w800, fontSize: 10)),
        ),
      ],
    );
  }

  Widget _buildStrengthsList() {
    return Column(
      children: [
        _buildStrengthItem("Robust Code & Project Links", "Live GitHub and Google Play links parsed without hyperlinking issues."),
        const SizedBox(height: 12),
        _buildStrengthItem("Academic Match Confirmed", "B.S. in Computer Science (2025) matched required junior engineering tier."),
        const SizedBox(height: 12),
        _buildStrengthItem("Standard Chronological Format", "Zero unrecognized visual tables, complex glyphs, or unreadable column splits."),
      ],
    );
  }

  Widget _buildStrengthItem(String title, String sub) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(LucideIcons.checkCircle2, size: 18, color: Color(0xFF22C55E)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                const SizedBox(height: 4),
                Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMissingSkillsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Recruiter search algorithms heavily weight these exact terms for modern Flutter postings:", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              _buildSkillChip("Riverpod"),
              _buildSkillChip("Unit Testing / Mockito"),
              _buildSkillChip("CI/CD (Fastlane)"),
              _buildSkillChip("SQLite / Hive"),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                const Icon(LucideIcons.layoutGrid, size: 16, color: Color(0xFF3B82F6)),
                const SizedBox(width: 10),
                const Expanded(child: Text("Auto-insert into \"Technical Toolkit\" section", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1E40AF)))),
                TextButton(onPressed: () {}, child: const Text("Apply (+8)", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF)))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.add, size: 12, color: Color(0xFF1E40AF)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF1E40AF))),
          const SizedBox(width: 6),
          const Icon(LucideIcons.helpCircle, size: 12, color: Color(0xFF3B82F6)),
        ],
      ),
    );
  }

  Widget _buildRewriteCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Bullet point #2 in your Internship section is task-oriented instead of results-driven:", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
          const SizedBox(height: 16),
          _buildRewriteItem(LucideIcons.xCircle, "Current (Vague description)", "\"Worked on the mobile application state management and fixed UI rendering lag in product catalog.\"", const Color(0xFFEF4444), const Color(0xFFFEF2F2)),
          const SizedBox(height: 12),
          _buildRewriteItem(LucideIcons.sparkles, "AI Optimized (STAR Framework)", "\"Refactored catalog state to Riverpod, cutting frame drops by 34% and improving warm startup latency by 180ms across 12K MAU.\"", const Color(0xFF1E40AF), const Color(0xFFEFF6FF), badge: "+12% ATS Rank"),
        ],
      ),
    );
  }

  Widget _buildRewriteItem(IconData icon, String label, String text, Color col, Color bg, {String? badge}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: col),
              const SizedBox(width: 8),
              Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: col)),
              if (badge != null) ...[
                const Spacer(),
                Text(badge, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF))),
              ]
            ],
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E293B), fontStyle: FontStyle.italic, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildTopTenCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle), child: const Icon(LucideIcons.trendingUp, color: Colors.white, size: 20)),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ready to jump into the Top 10%?", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF1E293B))),
                SizedBox(height: 2),
                Text("Applying both suggestions elevates this resume from 74 to an estimated 91 / 100.", style: TextStyle(fontSize: 11, color: Color(0xFF475569), fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(LucideIcons.sparkles, size: 18),
            label: const Text("Auto-Optimize Bullet Points with AI", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E40AF), foregroundColor: Colors.white, elevation: 0, padding: const EdgeInsets.symmetric(vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(LucideIcons.download, size: 18),
            label: const Text("Download Tailored PDF Resume", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF1E293B), side: const BorderSide(color: Color(0xFFE2E8F0)), padding: const EdgeInsets.symmetric(vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          ),
        ),
      ],
    );
  }
}
