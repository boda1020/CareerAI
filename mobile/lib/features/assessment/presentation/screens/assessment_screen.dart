import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:percent_indicator/percent_indicator.dart';

class AssessmentScreen extends StatelessWidget {
  const AssessmentScreen({super.key});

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
            _buildQuestionProgress(),
            const SizedBox(height: 12),
            _buildStepProgressBar(),
            const SizedBox(height: 16),
            _buildHeaderTags(),
            const SizedBox(height: 24),
            _buildQuestionSection(),
            const SizedBox(height: 24),
            _buildAnswerOptions(),
            const SizedBox(height: 32),
            _buildNavigationButtons(),
            const SizedBox(height: 40),
            _buildTelemetryHeader(),
            const SizedBox(height: 16),
            _buildTelemetryCard(),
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
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text('Skills Assessment',
        style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 16)),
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

  Widget _buildQuestionProgress() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text.rich(
          TextSpan(
            text: "Question 4 ",
            style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 14),
            children: [
              TextSpan(text: "/ 10", style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
            ]
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(20)),
          child: const Row(
            children: [
              Icon(LucideIcons.clock, size: 14, color: Color(0xFF1E40AF)),
              SizedBox(width: 6),
              Text("08:45 remaining", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 11)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildStepProgressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: const LinearProgressIndicator(
        value: 0.4,
        minHeight: 6,
        backgroundColor: Color(0xFFE2E8F0),
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E40AF)),
      ),
    );
  }

  Widget _buildHeaderTags() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)),
          child: const Row(
            children: [
              Icon(LucideIcons.gitBranch, size: 14, color: Color(0xFF1E40AF)),
              SizedBox(width: 6),
              Text("State Management & Lifecycle", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 10)),
            ],
          ),
        ),
        const Spacer(),
        const Row(
          children: [
            CircleAvatar(radius: 3, backgroundColor: Color(0xFF22C55E)),
            SizedBox(width: 6),
            Text("AI Diagnostic Active", style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w700, fontSize: 10)),
          ],
        )
      ],
    );
  }

  Widget _buildQuestionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("TECHNICAL ASSESSMENT • CORE CONCEPTS",
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF94A3B8), letterSpacing: 0.5)),
        const SizedBox(height: 12),
        const Text(
          "What is the primary architectural difference between StatelessWidget and StatefulWidget in Flutter's element tree rebuild cycle?",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B), height: 1.4),
        ),
      ],
    );
  }

  Widget _buildAnswerOptions() {
    return Column(
      children: [
        _buildOptionCard("A", "StatelessWidget rebuilds its element tree automatically on every frame render.", false),
        const SizedBox(height: 12),
        _buildOptionCard("B", "StatefulWidget creates a persistent State object that outlives widget rebuilds, while StatelessWidget instantiates a new immutable configuration.", true),
        const SizedBox(height: 12),
        _buildOptionCard("C", "StatelessWidget cannot accept constructor parameters.", false),
        const SizedBox(height: 12),
        _buildOptionCard("D", "StatefulWidget is deprecated in Flutter 3.x in favor of InheritedWidget.", false),
      ],
    );
  }

  Widget _buildOptionCard(String label, String text, bool selected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFEFF6FF) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: selected ? const Color(0xFF1E40AF).withOpacity(0.3) : const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF1E40AF) : const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: selected
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF1E293B), height: 1.4)),
                if (selected) ...[
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(LucideIcons.mapPin, size: 12, color: Color(0xFF1E40AF)),
                      SizedBox(width: 4),
                      Text("Selected benchmark choice", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                    ],
                  )
                ]
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.chevron_left, size: 20),
            label: const Text("Previous"),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF1E293B),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        const SizedBox(width: 12),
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
                Text("Next Question", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTelemetryHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            Icon(LucideIcons.activity, size: 18, color: Color(0xFF1E40AF)),
            SizedBox(width: 8),
            Text("Live Diagnostic Telemetry", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          ],
        ),
        Text("Real-time sync", style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildTelemetryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Color(0xFFF0FDF4), shape: BoxShape.circle),
                child: const Icon(LucideIcons.checkCircle2, color: Color(0xFF22C55E), size: 22),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Live Performance Preview", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xFF1E293B))),
                    Text("4/4 Completed Correctly", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(12)),
                child: const Text("100% Accuracy", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
              )
            ],
          ),
          const SizedBox(height: 20),
          _buildTelemetryDetail(LucideIcons.thumbsUp, "Demonstrated Strong Areas", ["Widget Lifecycle", "Dart Typing"], const Color(0xFFF0FDF4), const Color(0xFF22C55E)),
          const SizedBox(height: 12),
          _buildTelemetryDetail(LucideIcons.target, "Next Target Focus Area", ["Asynchronous Streams"], const Color(0xFFEFF6FF), const Color(0xFF3B82F6), isPending: true),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFF1F5F9), height: 1),
          const SizedBox(height: 20),
          Row(
            children: [
              CircularPercentIndicator(
                radius: 24.0,
                lineWidth: 5.0,
                percent: 0.82,
                progressColor: const Color(0xFF1E40AF),
                backgroundColor: const Color(0xFFF1F5F9),
                center: const Text("82%", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Current Readiness Projection", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF1E293B))),
                    Text("On track for Mid-Level Architecture clearance", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTelemetryDetail(IconData icon, String label, List<String> tags, Color tagBg, Color tagColor, {bool isPending = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: const Color(0xFF64748B)),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ...tags.map((tag) => Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: tagBg)),
                child: Row(
                  children: [
                    CircleAvatar(radius: 3, backgroundColor: tagColor),
                    const SizedBox(width: 6),
                    Text(tag, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
                  ],
                ),
              )).toList(),
              if (isPending) ...[
                const Spacer(),
                const Text("Pending test drill", style: TextStyle(fontSize: 10, color: Color(0xFF1E40AF), fontWeight: FontWeight.w700)),
              ]
            ],
          )
        ],
      ),
    );
  }
}
