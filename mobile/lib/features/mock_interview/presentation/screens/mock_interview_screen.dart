import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class MockInterviewScreen extends StatelessWidget {
  const MockInterviewScreen({super.key});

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
            _buildLiveSimulationHeader(),
            const SizedBox(height: 16),
            _buildDiagnosticDropdown(),
            const SizedBox(height: 24),
            _buildInterviewerSection(),
            const SizedBox(height: 16),
            _buildQuestionBubble(),
            const SizedBox(height: 12),
            _buildRecommendedStructure(),
            const SizedBox(height: 32),
            _buildResponseSection(),
            const SizedBox(height: 24),
            _buildVoiceClarityBar(),
            const SizedBox(height: 32),
            _buildSubmitButton(),
            const SizedBox(height: 12),
            _buildSecondaryActions(),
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
      title: const Text('11 — Mock Interview',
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

  Widget _buildLiveSimulationHeader() {
    return Container(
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF1E40AF), shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  const Text("LIVE SIMULATION", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 0.5)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
                child: const Row(
                  children: [
                    Icon(LucideIcons.mic, size: 12, color: Color(0xFFEF4444)),
                    SizedBox(width: 6),
                    Text("03:39", style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w800, fontSize: 11)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          const Text("Junior Flutter Developer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
          const Text("Technical & Architecture Screen", style: TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Question 2 of 5", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
              const Text("40% Completed", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.4,
              minHeight: 6,
              backgroundColor: Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E40AF)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiagnosticDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.checkCircle2, size: 16, color: Color(0xFF22C55E)),
          const SizedBox(width: 10),
          const Expanded(
            child: Text("Q1 Diagnostic: Dart Event Loop", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF1E293B))),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(8)),
            child: const Text("85%", style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.w800, fontSize: 10)),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.keyboard_arrow_down, size: 18, color: Color(0xFF64748B)),
        ],
      ),
    );
  }

  Widget _buildInterviewerSection() {
    return Row(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=devon'),
            ),
            Container(
              width: 12, height: 12,
              decoration: BoxDecoration(color: const Color(0xFF22C55E), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
            )
          ],
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Devon AI", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1E293B))),
                  SizedBox(width: 4),
                  Icon(Icons.verified, size: 14, color: Color(0xFF3B82F6)),
                ],
              ),
              Text("Lead Mobile Architect", style: TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(20)),
          child: const Row(
            children: [
              Icon(LucideIcons.volume2, size: 14, color: Color(0xFF1E40AF)),
              SizedBox(width: 6),
              Text("0:14", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 11)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildQuestionBubble() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "“Can you explain the difference between hot reload and hot restart in Flutter, and how state management like Riverpod behaves during each?”",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1E293B), height: 1.5),
      ),
    );
  }

  Widget _buildRecommendedStructure() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(LucideIcons.lightbulb, size: 18, color: Color(0xFF3B82F6)),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Recommended Structure:", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                SizedBox(height: 4),
                Text(
                  "1. VM injection differences • 2. Preservation vs wipe of widget element tree • 3. Riverpod StateProvider vs StateNotifierProvider retention.",
                  style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildResponseSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Text("Your Response", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(8)),
                  child: const Row(
                    children: [
                      CircleAvatar(radius: 3, backgroundColor: Color(0xFF1E40AF)),
                      SizedBox(width: 6),
                      Text("Live STT", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w800, fontSize: 10)),
                    ],
                  ),
                )
              ],
            ),
            const Text("142 words", style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8), fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "Hot reload injects updated source code files directly into the running Dart VM. Because the VM updates classes with the new fields and methods, the Flutter framework rebuilds the widget tree while preserving runtime state. In contrast, hot restart destroys the...",
            style: TextStyle(fontSize: 14, color: Color(0xFF475569), height: 1.6, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(LucideIcons.mic, size: 18),
                label: const Text("Recording Active", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E40AF),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            _buildIconButton(LucideIcons.x, const Color(0xFFF1F5F9), const Color(0xFF64748B)),
            const SizedBox(width: 12),
            _buildIconButton(LucideIcons.penTool, const Color(0xFFEFF6FF), const Color(0xFF1E40AF)),
          ],
        )
      ],
    );
  }

  Widget _buildIconButton(IconData icon, Color bg, Color col) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: 20, color: col),
    );
  }

  Widget _buildVoiceClarityBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.barChart2, size: 18, color: Color(0xFF1E40AF)),
          const SizedBox(width: 12),
          const Text("Voice Input Clarity", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
          const Spacer(),
          const Icon(Icons.graphic_eq, color: Color(0xFF1E40AF), size: 24),
          const Spacer(),
          const Text("Optimal Pace", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF166534))),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E40AF),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Submit Answer & Next", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryActions() {
    return Row(
      children: [
        Expanded(
          child: _buildSecondaryButton(LucideIcons.skipForward, "Skip Question", const Color(0xFFEFF6FF), const Color(0xFF1E40AF)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSecondaryButton(LucideIcons.xCircle, "End Session", const Color(0xFFFEF2F2), const Color(0xFF991B1B)),
        ),
      ],
    );
  }

  Widget _buildSecondaryButton(IconData icon, String label, Color bg, Color col) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: col),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: col, fontWeight: FontWeight.w800, fontSize: 13)),
        ],
      ),
    );
  }
}
