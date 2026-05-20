import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/register_model.dart';
import '../theme.dart';

class RegisterPreviewScreen extends StatelessWidget {
  final RegisterProject project;

  const RegisterPreviewScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passive Fire Register'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: 1.0,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white70),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _exportDialog(context),
            icon: const Icon(Icons.download_outlined),
            tooltip: 'Export to Excel',
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              _ProjectSummaryBar(project: project),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: project.entries.length,
                  itemBuilder: (context, index) {
                    final entry = project.entries[index];
                    return _EntryCard(entry: entry);
                  },
                ),
              ),
              _ExportBar(project: project),
            ],
          ),
        ),
      ),
    );
  }

  void _exportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export register'),
        content: const Text(
          'Export functionality will populate the Decon Excel template with your entries. '
          'This feature will be added in the next step.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _ProjectSummaryBar extends StatelessWidget {
  final RegisterProject project;

  const _ProjectSummaryBar({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.primary.withOpacity(0.06),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.siteAddress,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${project.jobNumber}  ·  ${DateFormat('dd MMM yyyy').format(project.date)}',
                  style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _TypeChip(label: 'U', count: project.unitPenos, color: AppTheme.unitColor),
          const SizedBox(width: 6),
          _TypeChip(label: 'F', count: project.floorPenos, color: AppTheme.floorColor),
          const SizedBox(width: 6),
          _TypeChip(label: 'R', count: project.riserPenos, color: AppTheme.riserColor),
          const SizedBox(width: 6),
          _TypeChip(label: 'W', count: project.wallPenos, color: AppTheme.wallColor),
        ],
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _TypeChip({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$label$count',
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final PenetrationEntry entry;

  const _EntryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.penoTypeColor(entry.photoImageId);
    final typeLabel = AppTheme.penoTypeLabel(entry.photoImageId);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: color.withOpacity(0.25)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    entry.photoImageId,
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800, color: color),
                  ),
                  Text(
                    typeLabel,
                    style: TextStyle(fontSize: 9, color: color.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Penetration ID: ${entry.penetrationId}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Remaining fields to be filled',
                    style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ExportBar extends StatelessWidget {
  final RegisterProject project;

  const _ExportBar({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${project.totalPenos} penetrations ready',
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary),
                  ),
                  const Text(
                    'Export to fill the Excel register template',
                    style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download_outlined, size: 18),
              label: const Text('Export Excel'),
            ),
          ],
        ),
      ),
    );
  }
}
