import 'package:flutter/material.dart';

import 'screens/complaint_form_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/track_complaint_screen.dart';
import 'services/esahyogi_api.dart';
import 'theme.dart';

class EsahyogiApp extends StatelessWidget {
  const EsahyogiApp({super.key, required this.api});

  final EsahyogiApi api;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eSahyogi',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: _AppShell(api: api),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell({required this.api});

  final EsahyogiApi api;

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  final ValueNotifier<String?> _trackingSeed = ValueNotifier<String?>(null);
  int _currentIndex = 0;

  void _goToComplaintForm() {
    setState(() {
      _currentIndex = 1;
    });
  }

  void _goToTracker([String? trackingCode]) {
    _trackingSeed.value = trackingCode;
    setState(() {
      _currentIndex = 2;
    });
  }

  @override
  void dispose() {
    _trackingSeed.dispose();
    widget.api.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            DashboardScreen(
              api: widget.api,
              onOpenComplaint: _goToComplaintForm,
              onOpenTracking: _goToTracker,
            ),
            ComplaintFormScreen(
              api: widget.api,
              onOpenTracking: _goToTracker,
            ),
            TrackComplaintScreen(
              api: widget.api,
              trackingSeed: _trackingSeed,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_customize_outlined),
            selectedIcon: Icon(Icons.dashboard_customize),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'File Complaint',
          ),
          NavigationDestination(
            icon: Icon(Icons.travel_explore_outlined),
            selectedIcon: Icon(Icons.travel_explore),
            label: 'Track',
          ),
        ],
      ),
    );
  }
}
