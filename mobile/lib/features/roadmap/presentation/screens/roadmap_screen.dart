import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';

class RoadmapScreen extends ConsumerWidget {
  const RoadmapScreen({super.key});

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
            const SizedBox(height: 16),
            _buildMilestoneBanner(),
            const SizedBox(height: 16),
            _buildRoadmapHeader(),
            const SizedBox(height: 24),
            _buildCurriculumPhases(),
            const SizedBox(height: 32),
            _buildTimelineHeader(),
            const SizedBox(height: 20),
            _buildVerticalTimeline(),
            const SizedBox(height: 32),
            _buildSectionHeader("RECOMMENDED RESOURCE", "Curated"),
            const SizedBox(height: 12),
            _buildResourceCard(),
            const SizedBox(height: 24),
            _buildPeerBanner(),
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
      title: const Text('Roadmap',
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

  Widget _buildMilestoneBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
            child: const Icon(LucideIcons.trophy, color: Color(0xFF22C55E), size: 18),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("LATEST MILESTONE •", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF), letterSpacing: 0.5)),
              Text("Badge: Flutter UI Pioneer", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            ],
          ),
          const Spacer(),
          const Icon(LucideIcons.medal, size: 20, color: Color(0xFF1E40AF)),
        ],
      ),
    );
  }

  Widget _buildRoadmapHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      children: [
                        Icon(LucideIcons.gitPullRequest, size: 10, color: Color(0xFF1E40AF)),
                        SizedBox(width: 4),
                        Text("Flutter Track", style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w700, fontSize: 9)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text("Junior Flutter Engineer", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  const Text("Adaptive career progression\nroadmap", style: TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w500, height: 1.4)),
                ],
              ),
              CircularPercentIndicator(
                radius: 45.0, lineWidth: 8.0, percent: 0.52,
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: const Color(0xFF1E40AF),
                backgroundColor: const Color(0xFFF1F5F9),
                center: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("52%", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF1E293B))),
                    Text("Done", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.grey[500])),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildHeaderStat(LucideIcons.checkCircle2, "Completed", "26 / 50 Tasks")),
              const SizedBox(width: 12),
              Expanded(child: _buildHeaderStat(LucideIcons.clock, "Est. Completion", "6 Weeks")),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildHeaderStat(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: const Color(0xFF1E40AF)),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
        ],
      ),
    );
  }

  Widget _buildCurriculumPhases() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("CURRICULUM PHASES", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B), letterSpacing: 0.5)),
            Text("Phase 2 of 4", style: TextStyle(fontSize: 11, color: Color(0xFF3B82F6), fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildPhaseCard("Phase 1: Foundations", "Dart & Widgets", true, false),
              const SizedBox(width: 12),
              _buildPhaseCard("Phase 2: Architecture", "State & Riverpod", false, true),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildPhaseCard(String title, String sub, bool done, bool active) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF1E40AF) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: active ? const Color(0xFF1E40AF) : const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: active ? Colors.white : (done ? const Color(0xFFDCFCE7) : const Color(0xFFF1F5F9)), shape: BoxShape.circle),
                child: active
                  ? const Text("2", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF)))
                  : Icon(done ? Icons.check : Icons.lock, size: 10, color: done ? const Color(0xFF22C55E) : const Color(0xFF94A3B8)),
              ),
              if (active || done) Text(active ? "Active" : "Done", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: active ? Colors.white : const Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: active ? Colors.white : const Color(0xFF1E293B))),
          Text(sub, style: TextStyle(fontSize: 11, color: active ? Colors.white70 : const Color(0xFF64748B), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildTimelineHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("CURRENT FOCUS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF), letterSpacing: 0.5)),
                SizedBox(height: 4),
                Text("Phase 2: State Management & Architecture", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(LucideIcons.clock, size: 12, color: Color(0xFF64748B)),
                    SizedBox(width: 4),
                    Text("2.5 weeks", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
                    SizedBox(width: 12),
                    Icon(LucideIcons.layout, size: 12, color: Color(0xFF64748B)),
                    SizedBox(width: 4),
                    Text("5 Interactive Modules", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
                  ],
                )
              ],
            ),
          ),
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12)), child: const Icon(LucideIcons.navigation, size: 20, color: Color(0xFF1E40AF))),
        ],
      ),
    );
  }

  Widget _buildVerticalTimeline() {
    return Column(
      children: [
        _buildTimelineItem("Mastering Flutter Provider Pattern", "Deep dive into ChangeNotifier, Consumer, and MultiProvider tree bindings.", "45 min", TimelineState.completed),
        _buildTimelineItem("Riverpod 2.0 & AsyncNotifier", "Compile-safe code generation, AsyncValue handling, and autoDispose lifecycle.", "2 of 3 Done", TimelineState.inProgress),
        _buildTimelineItem("BLoC Architecture & Event-State Cycle", "Stream transformers, BlocObserver, and decoupled state management patterns.", "45 min lesson", TimelineState.upNext),
        _buildTimelineItem("Repository Pattern & Dependency Injection", "Decoupling data sources using injectable and get_it singletons.", "1.5 hours", TimelineState.locked),
        _buildTimelineItem("Unit Testing State Notifiers", "Mocking state listeners, stream expectations, and test coverage criteria.", "1 hour", TimelineState.locked),
      ],
    );
  }

  Widget _buildTimelineItem(String title, String sub, String meta, TimelineState state) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: state == TimelineState.completed ? const Color(0xFFDCFCE7) : (state == TimelineState.inProgress ? const Color(0xFF1E40AF) : (state == TimelineState.upNext ? const Color(0xFFEFF6FF) : Colors.white)),
                  shape: BoxShape.circle,
                  border: Border.all(color: state == TimelineState.locked ? const Color(0xFFE2E8F0) : (state == TimelineState.upNext ? const Color(0xFFDBEAFE) : Colors.transparent)),
                ),
                child: Icon(
                  state == TimelineState.completed ? Icons.check : (state == TimelineState.inProgress ? LucideIcons.trendingUp : (state == TimelineState.upNext ? LucideIcons.clock : LucideIcons.lock)),
                  size: 16, color: state == TimelineState.completed ? const Color(0xFF22C55E) : (state == TimelineState.inProgress ? Colors.white : (state == TimelineState.upNext ? const Color(0xFF1E40AF) : const Color(0xFF94A3B8))),
                ),
              ),
              Expanded(child: Container(width: 2, color: const Color(0xFFF1F5F9))),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20),
                border: Border.all(color: state == TimelineState.inProgress ? const Color(0xFFDBEAFE) : const Color(0xFFF1F5F9)),
                boxShadow: state == TimelineState.inProgress ? [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)] : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (state == TimelineState.completed) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)), child: const Text("Completed 100%", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF166534)))),
                      if (state == TimelineState.inProgress) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(6)), child: const Text("In Progress", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF1E40AF)))),
                      if (state == TimelineState.upNext) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(6)), child: const Text("Up Next", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF64748B)))),
                      if (state == TimelineState.locked) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(6)), child: const Text("Locked", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF94A3B8)))),
                      Text(meta, style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: state == TimelineState.locked ? const Color(0xFF94A3B8) : const Color(0xFF1E293B))),
                  const SizedBox(height: 4),
                  Text(sub, style: TextStyle(fontSize: 11, color: state == TimelineState.locked ? const Color(0xFFCBD5E1) : const Color(0xFF64748B), height: 1.4, fontWeight: FontWeight.w500)),
                  if (state == TimelineState.completed) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(LucideIcons.checkCircle, size: 14, color: Color(0xFF22C55E)),
                        const SizedBox(width: 6),
                        const Text("Assessment Passed", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF166534))),
                        const Spacer(),
                        const Text("Review", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
                        const Icon(Icons.chevron_right, size: 14, color: Color(0xFF64748B)),
                      ],
                    )
                  ],
                  if (state == TimelineState.inProgress) ...[
                    const SizedBox(height: 12),
                    ClipRRect(borderRadius: BorderRadius.circular(10), child: const LinearProgressIndicator(value: 0.66, minHeight: 4, backgroundColor: Color(0xFFF1F5F9), valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1E40AF)))),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Step: CodeLab 03", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
                        ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E40AF), foregroundColor: Colors.white, elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 12), minimumSize: const Size(0, 32), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Row(children: [Text("Resume Exercise", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)), SizedBox(width: 4), Icon(Icons.play_arrow, size: 14)])),
                      ],
                    )
                  ],
                  if (state == TimelineState.upNext) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(LucideIcons.video, size: 14, color: Color(0xFF64748B)),
                        const SizedBox(width: 4),
                        const Text("Video & Quiz", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
                        const Spacer(),
                        Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: const Color(0xFFEFF6FF), shape: BoxShape.circle), child: const Icon(Icons.play_arrow, size: 16, color: Color(0xFF1E40AF))),
                      ],
                    )
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(LucideIcons.sparkles, size: 18, color: Color(0xFF1E40AF)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B), letterSpacing: 0.5)),
          ],
        ),
        Text(subtitle, style: TextStyle(fontSize: 11, color: Color(0xFF3B82F6), fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildResourceCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1F5F9))),
      child: Row(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network('https://via.placeholder.com/60', width: 60, height: 60, fit: BoxFit.cover)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(LucideIcons.bookOpen, size: 12, color: Color(0xFF1E40AF)),
                    const SizedBox(width: 4),
                    const Text("OFFICIAL DOCS & CODELABS", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Color(0xFF1E40AF))),
                  ],
                ),
                const SizedBox(height: 4),
                const Text("Official Riverpod Documentation & Code Labs", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                const SizedBox(height: 2),
                const Text("Recommended companion guide by Remi Rousselet. Includes rea...", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)), child: const Icon(LucideIcons.externalLink, size: 16, color: Color(0xFF94A3B8))),
        ],
      ),
    );
  }

  Widget _buildPeerBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Stack(
              children: [
                const CircleAvatar(radius: 14, backgroundColor: Color(0xFF1E40AF), child: Text("JZ", style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold))),
                const Positioned(left: 18, child: CircleAvatar(radius: 14, backgroundColor: Color(0xFF3B82F6), child: Text("AK", style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold)))),
                const Positioned(left: 36, child: CircleAvatar(radius: 14, backgroundColor: Color(0xFFDCFCE7), child: Text("+14", style: TextStyle(fontSize: 9, color: Color(0xFF166534), fontWeight: FontWeight.bold)))),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Peer Study Circle", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                Text("16 engineers studying...", style: TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF1E40AF), elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: Color(0xFFE2E8F0)))), child: const Text("Join Chat", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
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
          _buildNavItem(LucideIcons.gitPullRequest, "Roadmap", true, () {}),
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

enum TimelineState { completed, inProgress, upNext, locked }
