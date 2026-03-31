import 'package:flutter/material.dart';

import '../data/constants.dart';
import '../models/esahyogi_models.dart';
import '../services/esahyogi_api.dart';
import '../theme.dart';
import '../widgets/common.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.api,
    required this.onOpenComplaint,
    required this.onOpenTracking,
  });

  final EsahyogiApi api;
  final VoidCallback onOpenComplaint;
  final void Function([String? trackingCode]) onOpenTracking;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<DashboardStats> _statsFuture;

  @override
  void initState() {
    super.initState();
    _statsFuture = widget.api.fetchStats();
  }

  Future<void> _refreshStats() async {
    final future = widget.api.fetchStats();
    setState(() {
      _statsFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // The FutureBuilder will render the error state.
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width - 40;
    final tileWidth = width > 760 ? (width - 16) / 2 : width;

    return RefreshIndicator(
      onRefresh: _refreshStats,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        children: [
          ScreenHeader(
            eyebrow: 'Android citizen portal',
            title: 'eSahyogi',
            subtitle:
                'A Flutter-first mobile companion for complaint filing, live status tracking, and quick access to civic services.',
            actions: [
              FilledButton.icon(
                onPressed: widget.onOpenComplaint,
                icon: const Icon(Icons.note_add_outlined),
                label: const Text('File Complaint'),
              ),
              OutlinedButton.icon(
                onPressed: () => widget.onOpenTracking(),
                icon: const Icon(Icons.search),
                label: const Text('Track Status'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          NoticeCard(
            icon: Icons.settings_ethernet,
            title: 'Backend endpoint',
            message:
                'Default API base URL: ${widget.api.baseUrl}. For Android emulator + local Flask, keep it on 10.0.2.2:5000 or replace it with your deployed API using --dart-define.',
          ),
          const SizedBox(height: 24),
          const SectionHeading(
            title: 'Live dashboard',
            subtitle: 'Pulled from the existing Flask complaint APIs.',
          ),
          const SizedBox(height: 12),
          FutureBuilder<DashboardStats>(
            future: _statsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const NoticeCard(
                  icon: Icons.sync,
                  title: 'Loading stats',
                  message: 'Fetching complaint numbers from the server...',
                );
              }

              if (snapshot.hasError) {
                return NoticeCard(
                  icon: Icons.cloud_off,
                  title: 'Could not load stats',
                  message: snapshot.error.toString(),
                  action: FilledButton.tonalIcon(
                    onPressed: _refreshStats,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                );
              }

              final stats = snapshot.data ?? const DashboardStats();

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  SizedBox(
                    width: tileWidth,
                    child: StatCard(
                      title: 'Total complaints',
                      value: '${stats.total}',
                      footnote: 'All complaints received',
                      icon: Icons.folder_open_outlined,
                      accent: AppPalette.navy,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: StatCard(
                      title: 'Pending cases',
                      value: '${stats.pending}',
                      footnote: 'Needs department action',
                      icon: Icons.pending_actions_outlined,
                      accent: const Color(0xFFC77900),
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: StatCard(
                      title: 'Resolved cases',
                      value: '${stats.resolved}',
                      footnote: 'Closed or resolved',
                      icon: Icons.verified_outlined,
                      accent: AppPalette.green,
                    ),
                  ),
                  SizedBox(
                    width: tileWidth,
                    child: StatCard(
                      title: 'Resolution rate',
                      value: '${stats.resolutionRate}%',
                      footnote: 'Based on current API totals',
                      icon: Icons.auto_graph_outlined,
                      accent: AppPalette.saffron,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 28),
          const SectionHeading(
            title: 'What the mobile app includes',
            subtitle: 'A solid MVP based on your current portal and backend.',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: tileWidth,
                child: const FeatureCard(
                  icon: Icons.fact_check_outlined,
                  title: 'Complaint registration',
                  description:
                      'Captures the backend-required fields and submits them to /api/complaints/.',
                ),
              ),
              SizedBox(
                width: tileWidth,
                child: const FeatureCard(
                  icon: Icons.timeline_outlined,
                  title: 'Status tracking',
                  description:
                      'Searches by tracking ID and shows timeline updates with department routing details.',
                ),
              ),
              SizedBox(
                width: tileWidth,
                child: const FeatureCard(
                  icon: Icons.hub_outlined,
                  title: 'Backend-ready structure',
                  description:
                      'The app points to your Flask API and can be moved to staging or production with one config flag.',
                ),
              ),
              SizedBox(
                width: tileWidth,
                child: const FeatureCard(
                  icon: Icons.android_outlined,
                  title: 'Android-first setup',
                  description:
                      'Generated as a standalone Flutter Android project outside the website folder.',
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const SectionHeading(
            title: 'Popular complaint routes',
            subtitle: 'Quick visual alignment with the web portal services.',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: departmentOptions
                .map(
                  (department) => Chip(
                    label: Text(department),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFDDE3EE)),
                    avatar: const Icon(
                      Icons.account_tree_outlined,
                      size: 18,
                      color: AppPalette.navy,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
