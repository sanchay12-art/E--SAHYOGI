import 'package:flutter/material.dart';

import '../models/esahyogi_models.dart';
import '../services/esahyogi_api.dart';
import '../theme.dart';
import '../utils/formatters.dart';
import '../widgets/common.dart';

class TrackComplaintScreen extends StatefulWidget {
  const TrackComplaintScreen({
    super.key,
    required this.api,
    required this.trackingSeed,
  });

  final EsahyogiApi api;
  final ValueNotifier<String?> trackingSeed;

  @override
  State<TrackComplaintScreen> createState() => _TrackComplaintScreenState();
}

class _TrackComplaintScreenState extends State<TrackComplaintScreen> {
  final _trackingController = TextEditingController();
  ComplaintStatus? _complaint;
  String? _error;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    widget.trackingSeed.addListener(_consumeTrackingSeed);
  }

  @override
  void dispose() {
    widget.trackingSeed.removeListener(_consumeTrackingSeed);
    _trackingController.dispose();
    super.dispose();
  }

  void _consumeTrackingSeed() {
    final seed = widget.trackingSeed.value;
    if (seed == null || seed.isEmpty) {
      return;
    }

    _trackingController.text = seed;
    widget.trackingSeed.value = null;
    _trackComplaint();
  }

  Future<void> _trackComplaint() async {
    FocusScope.of(context).unfocus();

    final trackingId = _trackingController.text.trim().toUpperCase();
    if (trackingId.isEmpty) {
      setState(() {
        _error = 'Please enter a tracking ID';
        _complaint = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final complaint = await widget.api.fetchComplaint(trackingId);
      if (!mounted) {
        return;
      }

      setState(() {
        _complaint = complaint;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _complaint = null;
        _error = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
      children: [
        const ScreenHeader(
          eyebrow: 'Tracking center',
          title: 'Track complaint status',
          subtitle:
              'Search by complaint ID and view department, current status, history, and attachments from the backend.',
        ),
        const SizedBox(height: 20),
        SurfaceCard(
          child: Column(
            children: [
              TextField(
                controller: _trackingController,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _trackComplaint(),
                decoration: const InputDecoration(
                  labelText: 'Tracking ID',
                  hintText: 'Example: CMP-1234ABCD',
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isLoading ? null : _trackComplaint,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.search),
                  label: Text(_isLoading ? 'Searching...' : 'Track Complaint'),
                ),
              ),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 18),
          NoticeCard(
            icon: Icons.error_outline,
            title: 'Tracking failed',
            message: _error!,
          ),
        ],
        if (_complaint != null) ...[
          const SizedBox(height: 24),
          const SectionHeading(
            title: 'Complaint summary',
            subtitle: 'High-signal details from the complaint record.',
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _complaint!.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppPalette.textStrong,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _complaint!.code,
                          style: const TextStyle(
                            color: AppPalette.textMuted,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    StatusBadge(status: _complaint!.status),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  _complaint!.description,
                  style: const TextStyle(
                    height: 1.5,
                    color: AppPalette.textMuted,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    MetaChip(label: 'Department', value: _complaint!.department),
                    MetaChip(label: 'Priority', value: _complaint!.priority),
                    MetaChip(label: 'Category', value: _complaint!.category),
                    MetaChip(label: 'Citizen', value: _complaint!.name),
                    MetaChip(
                      label: 'Location',
                      value:
                          '${_complaint!.city}, ${_complaint!.state}${_complaint!.pincode.isNotEmpty ? ' - ${_complaint!.pincode}' : ''}',
                    ),
                    MetaChip(
                      label: 'Created',
                      value: formatDate(_complaint!.createdAt),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeading(
            title: 'Update timeline',
            subtitle: 'Each backend status update is shown in order.',
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            child: Column(
              children: _complaint!.updates.isEmpty
                  ? const [
                      NoticeCard(
                        icon: Icons.history_toggle_off,
                        title: 'No timeline entries',
                        message:
                            'The complaint exists but there are no update rows yet.',
                      ),
                    ]
                  : _complaint!.updates
                      .map((update) => TimelineRow(update: update))
                      .toList(),
            ),
          ),
          if (_complaint!.attachments.isNotEmpty) ...[
            const SizedBox(height: 24),
            const SectionHeading(
              title: 'Attachments',
              subtitle: 'Files already linked to this complaint.',
            ),
            const SizedBox(height: 12),
            SurfaceCard(
              child: Column(
                children: _complaint!.attachments
                    .map(
                      (attachment) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.attach_file,
                              color: AppPalette.navy,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    attachment.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppPalette.textStrong,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${attachment.type} • ${formatBytes(attachment.size)}',
                                    style: const TextStyle(
                                      color: AppPalette.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
