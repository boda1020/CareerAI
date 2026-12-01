import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CareerAnalysisScreen extends StatelessWidget {
  const CareerAnalysisScreen({super.key});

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
            _buildTitleSection(),
            const SizedBox(height: 24),
            _buildReadinessCard(),
            const SizedBox(height: 32),
            _buildStrengthsSection(),
            const SizedBox(height: 32),
            _buildGapsSection(),
            const SizedBox(height: 32),
            _buildPivotCard(),
            const SizedBox(height: 24),
            _buildCoachNote(),
            const SizedBox(height: 24),
            _buildActionButton(),
            const SizedBox(height: 16),
            _buildFooterNote(),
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
      title: Row(
        children: [
          Image.network('https://via.placeholder.com/24', width: 24, height: 24), // CareerAI Logo Placeholder
          const SizedBox(width: 8),
          const Text('Mock Interv...', style: TextStyle(color: Color(0xFF1E293B), fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
      actions: [
        const Padding(
          padding: EdgeInsets.only(right: 16),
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

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("AI Career Analysis",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Icon(LucideIcons.refreshCcw, size: 12, color: Color(0xFF1E40AF)),
                  SizedBox(width: 6),
                  Text("Refresh", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 11)),
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: 4),
        const Text("Benchmarked against Junior Flutter Roles (Global & Regional)",
            style: TextStyle(color: Color(0xFF64748B), fontSize: 12, fontWeight: FontWeight.w500)),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildSmallBadge(LucideIcons.clock, "Synthesized 2 hours ago", const Color(0xFFF1F5F9), const Color(0xFF64748B)),
            const SizedBox(width: 8),
            _buildSmallBadge(LucideIcons.sparkles, "AI Powered", const Color(0xFFEFF6FF), const Color(0xFF1E40AF)),
          ],
        )
      ],
    );
  }

  Widget _buildSmallBadge(IconData icon, String text, Color bg, Color textCol) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Icon(icon, size: 10, color: textCol),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(color: textCol, fontWeight: FontWeight.w700, fontSize: 9)),
        ],
      ),
    );
  }

  Widget _buildReadinessCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("ASSESSMENT STATUS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  const Text("Junior Developer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      children: [
                        Icon(LucideIcons.medal, size: 12, color: Color(0xFF1E40AF)),
                        SizedBox(width: 6),
                        Text("Tier 2 • Advanced Beginner", style: TextStyle(color: Color(0xFF475569), fontWeight: FontWeight.w700, fontSize: 10)),
                      ],
                    ),
                  )
                ],
              ),
              CircularPercentIndicator(
                radius: 40.0,
                lineWidth: 8.0,
                percent: 0.76,
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: const Color(0xFF1E40AF),
                backgroundColor: const Color(0xFFF1F5F9),
                center: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("76%", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                    Text("MATCH", style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: Colors.grey[500])),
                  ],
                ),
                footer: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text("Readiness Index", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[500])),
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildStatBox("Global Flutter Avg", "64%", "+12% ahead", const Color(0xFF22C55E))),
              const SizedBox(width: 12),
              Expanded(child: _buildStatBox("Regional Hiring Threshold", "78%", "-2% delta", const Color(0xFFEF4444))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String val, String sub, Color subCol) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(val, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
              const SizedBox(width: 6),
              Text(sub, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: subCol)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStrengthsSection() {
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Color(0xFFF0FDF4), shape: BoxShape.circle),
              child: const Icon(LucideIcons.checkCircle2, color: Color(0xFF22C55E), size: 18),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Strengths & Superpowers", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  Text("Validated via code repos & self-assessments", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(12)),
              child: const Text("3 High", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
            )
          ],
        ),
        const SizedBox(height: 16),
        _buildStrengthCard("Dart OOP & Clean Architecture", "Ranked in top 15% of regional junior candidates", "94th pct"),
        const SizedBox(height: 12),
        _buildStrengthCard("REST API & JSON Serialization", "Strong error interception, async handling & DTO generation", "88th pct"),
        const SizedBox(height: 12),
        _buildStrengthCard("Git & GitHub Collaborative Flow", "Multi-branch management, PR conventions & merge resolution", "82nd pct"),
      ],
    );
  }

  Widget _buildStrengthCard(String title, String sub, String pct) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(LucideIcons.checkCircle, size: 16, color: Color(0xFF22C55E)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF1E293B))),
                    Text(pct, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGapsSection() {
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Color(0xFFFEF2F2), shape: BoxShape.circle),
              child: const Icon(LucideIcons.alertTriangle, color: Color(0xFFEF4444), size: 18),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Critical Skill Gaps", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  Text("Direct blockers detected from 142 target listings", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(12)),
              child: const Text("3 Blockers", style: TextStyle(color: Color(0xFF991B1B), fontWeight: FontWeight.w800, fontSize: 10)),
            )
          ],
        ),
        const SizedBox(height: 16),
        _buildGapCard("Riverpod & StateNotifier Pattern", "Required by 82% of open junior roles", "High Impact", const Color(0xFFEF4444), 0.8),
        const SizedBox(height: 12),
        _buildGapCard("Automated Unit & Widget Testing", "Present in 68% of role descriptions", "Medium", const Color(0xFFB91C1C), 0.6),
        const SizedBox(height: 12),
        _buildGapCard("Offline Caching with Hive / SQLite", "Identified in 54% of production code tests", "Moderate", const Color(0xFF7F1D1D), 0.5),
      ],
    );
  }

  Widget _buildGapCard(String title, String sub, String impact, Color barCol, double val) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.alertCircle, size: 16, color: Color(0xFFEF4444)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF1E293B))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: impact == "High Impact" ? const Color(0xFFB91C1C) : const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(8)),
                          child: Text(impact, style: TextStyle(color: impact == "High Impact" ? Colors.white : const Color(0xFF475569), fontWeight: FontWeight.w800, fontSize: 9)),
                        )
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(value: val, minHeight: 6, backgroundColor: const Color(0xFFE2E8F0), valueColor: AlwaysStoppedAnimation<Color>(barCol)),
          ),
        ],
      ),
    );
  }

  Widget _buildPivotCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFDBEAFE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.gitPullRequest, size: 16, color: Color(0xFF1E40AF)),
              SizedBox(width: 8),
              Text("Career Pivot Opportunity", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(LucideIcons.monitor, size: 20, color: Color(0xFF1E40AF)),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("React Native Junior Fast-Track", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF1E293B))),
                    SizedBox(height: 4),
                    Text.rich(
                      TextSpan(
                        text: "Your declarative UI instincts and REST grounding mean you qualify for React Native roles with only ",
                        style: TextStyle(fontSize: 11, color: Color(0xFF475569), fontWeight: FontWeight.w500, height: 1.4),
                        children: [
                          TextSpan(text: "2 weeks of bridge learning", style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                          TextSpan(text: " (JS/TS fundamentals + Hooks)."),
                        ]
                      )
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(LucideIcons.trendingUp, size: 14, color: Color(0xFF22C55E)),
                  SizedBox(width: 6),
                  Text("+280 Regional Openings", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF166534))),
                ],
              ),
              const Row(
                children: [
                  Text("Explore Bridge", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                  Icon(Icons.arrow_forward, size: 14, color: Color(0xFF1E40AF)),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCoachNote() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 18,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=coach'),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Coach Diagnostic Note", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8))),
              Text("\"Closing Riverpod and Unit Testing will elevate your callback rate from ~18% to over 65%.\"",
                  style: TextStyle(fontSize: 11, color: Color(0xFF475569), fontWeight: FontWeight.w600, fontStyle: FontStyle.italic)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(LucideIcons.refreshCw, size: 18),
        label: const Text("Update Learning Roadmap with These Gaps", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E40AF),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  Widget _buildFooterNote() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.check, size: 14, color: Color(0xFF94A3B8)),
        SizedBox(width: 6),
        Text("Schedules automated exercises and test suites in your daily routine",
            style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
      ],
    );
  }
}
