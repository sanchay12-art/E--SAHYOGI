import 'package:esahyogi_app/main.dart';
import 'package:esahyogi_app/src/models/esahyogi_models.dart';
import 'package:esahyogi_app/src/services/esahyogi_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders eSahyogi dashboard shell', (tester) async {
    await tester.pumpWidget(MyApp(api: FakeEsahyogiApi()));
    await tester.pump();

    expect(find.text('eSahyogi'), findsOneWidget);
    expect(find.text('Live dashboard'), findsOneWidget);
    expect(
      find.widgetWithText(FilledButton, 'File Complaint'),
      findsOneWidget,
    );
  });
}

class FakeEsahyogiApi extends EsahyogiApi {
  FakeEsahyogiApi() : super();

  @override
  Future<DashboardStats> fetchStats() async {
    return const DashboardStats(total: 128, pending: 24, resolved: 104);
  }

  @override
  Future<ComplaintSubmissionResult> submitComplaint(ComplaintDraft draft) async {
    return const ComplaintSubmissionResult(
      code: 'CMP-TEST1234',
      status: 'Pending',
      message: 'Complaint registered successfully',
    );
  }

  @override
  Future<ComplaintStatus> fetchComplaint(String trackingId) async {
    return ComplaintStatus(
      code: trackingId,
      name: 'Test Citizen',
      title: 'Water supply disruption',
      department: 'Water Department',
      category: 'Water Supply',
      priority: 'High',
      status: 'Pending',
      description: 'Water has not been available for two days.',
      state: 'Delhi',
      city: 'New Delhi',
      pincode: '110001',
      area: 'Connaught Place',
      location: 'Block A',
      createdAt: DateTime.parse('2026-03-24T08:00:00Z'),
      updatedAt: DateTime.parse('2026-03-24T10:00:00Z'),
      updates: const [
        ComplaintTimelineUpdate(
          date: '24 Mar 2026 01:30 PM',
          status: 'Pending',
          description: 'Complaint registered successfully.',
        ),
      ],
      attachments: const [],
    );
  }
}
