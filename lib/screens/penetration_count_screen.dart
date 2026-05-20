import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/register_model.dart';
import '../theme.dart';
import 'register_preview_screen.dart';

class PenetrationCountScreen extends StatefulWidget {
  final RegisterProject project;

  const PenetrationCountScreen({super.key, required this.project});

  @override
  State<PenetrationCountScreen> createState() => _PenetrationCountScreenState();
}

class _PenetrationCountScreenState extends State<PenetrationCountScreen> {
  late int _unit;
  late int _floor;
  late int _riser;
  late int _wall;

  @override
  void initState() {
    super.initState();
    _unit = widget.project.unitPenos;
    _floor = widget.project.floorPenos;
    _riser = widget.project.riserPenos;
    _wall = widget.project.wallPenos;
  }

  int get _total => _unit + _floor + _riser + _wall;

  List<String> get _previewIds {
    final ids = <String>[];
    for (int i = 1; i <= _unit; i++) ids.add('U$i');
    for (int i = 1; i <= _floor; i++) ids.add('F$i');
    for (int i = 1; i <= _riser; i++) ids.add('R$i');
    for (int i = 1; i <= _wall; i++) ids.add('W$i');
    return ids;
  }

  void _proceed() {
    if (_total == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one penetration'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    widget.project.unitPenos = _unit;
    widget.project.floorPenos = _floor;
    widget.project.riserPenos = _riser;
    widget.project.wallPenos = _wall;
    widget.project.generateEntries();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterPreviewScreen(project: widget.project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Passive Fire Register'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: 0.66,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white70),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StepHeader(
                  step: 2,
                  total: 3,
                  title: 'Penetration counts',
                  subtitle: 'How many of each type are there?',
                ),
                const SizedBox(height: 28),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _CounterRow(
                          label: 'Unit penetrations',
                          prefix: 'U',
                          color: AppTheme.unitColor,
                          icon: Icons.home_outlined,
                          value: _unit,
                          onChanged: (v) => setState(() => _unit = v),
                        ),
                        const _Divider(),
                        _CounterRow(
                          label: 'Floor penetrations',
                          prefix: 'F',
                          color: AppTheme.floorColor,
                          icon: Icons.layers_outlined,
                          value: _floor,
                          onChanged: (v) => setState(() => _floor = v),
                        ),
                        const _Divider(),
                        _CounterRow(
                          label: 'Riser penetrations',
                          prefix: 'R',
                          color: AppTheme.riserColor,
                          icon: Icons.vertical_align_center_outlined,
                          value: _riser,
                          onChanged: (v) => setState(() => _riser = v),
                        ),
                        const _Divider(),
                        _CounterRow(
                          label: 'Wall penetrations',
                          prefix: 'W',
                          color: AppTheme.wallColor,
                          icon: Icons.crop_square_outlined,
                          value: _wall,
                          onChanged: (v) => setState(() => _wall = v),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                if (_total > 0) ...[
                  _PreviewCard(ids: _previewIds, total: _total),
                  const SizedBox(height: 20),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _total > 0 ? _proceed : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Generate $_total entries'),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CounterRow extends StatefulWidget {
  final String label;
  final String prefix;
  final Color color;
  final IconData icon;
  final int value;
  final ValueChanged<int> onChanged;

  const _CounterRow({
    required this.label,
    required this.prefix,
    required this.color,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  State<_CounterRow> createState() => _CounterRowState();
}

class _CounterRowState extends State<_CounterRow> {
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.value == 0 ? '' : '${widget.value}');
  }

  @override
  void didUpdateWidget(_CounterRow old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) {
      final newText = widget.value == 0 ? '' : '${widget.value}';
      if (_ctrl.text != newText) _ctrl.text = newText;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _decrement() {
    if (widget.value > 0) {
      final newVal = widget.value - 1;
      _ctrl.text = newVal == 0 ? '' : '$newVal';
      widget.onChanged(newVal);
    }
  }

  void _increment() {
    final newVal = widget.value + 1;
    _ctrl.text = '$newVal';
    widget.onChanged(newVal);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: widget.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(widget.icon, size: 18, color: widget.color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary)),
                Text(
                  widget.value > 0
                      ? '${widget.prefix}1 → ${widget.prefix}${widget.value}'
                      : 'None',
                  style: TextStyle(
                      fontSize: 12,
                      color: widget.value > 0 ? widget.color : AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          _CounterButton(
            icon: Icons.remove,
            onTap: widget.value > 0 ? _decrement : null,
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: 52,
            child: TextField(
              controller: _ctrl,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: widget.color, width: 2),
                ),
                filled: true,
                fillColor: Colors.white,
                hintText: '0',
              ),
              onChanged: (v) {
                final parsed = int.tryParse(v) ?? 0;
                widget.onChanged(parsed);
              },
            ),
          ),
          const SizedBox(width: 4),
          _CounterButton(
            icon: Icons.add,
            onTap: _increment,
            color: widget.color,
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;

  const _CounterButton({required this.icon, this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(
              color: onTap == null ? AppTheme.border : (color ?? AppTheme.primary)),
          borderRadius: BorderRadius.circular(8),
          color: onTap == null
              ? AppTheme.surface
              : (color ?? AppTheme.primary).withOpacity(0.08),
        ),
        child: Icon(icon,
            size: 18,
            color: onTap == null ? AppTheme.textSecondary : (color ?? AppTheme.primary)),
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final List<String> ids;
  final int total;

  const _PreviewCard({required this.ids, required this.total});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.preview_outlined, size: 16, color: AppTheme.textSecondary),
                const SizedBox(width: 6),
                Text(
                  'Photo IDs preview — $total entries',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ids.map((id) {
                final color = AppTheme.penoTypeColor(id);
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Text(
                    id,
                    style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700, color: color),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Divider(color: AppTheme.border, height: 1);
  }
}

class _StepHeader extends StatelessWidget {
  final int step;
  final int total;
  final String title;
  final String subtitle;

  const _StepHeader({
    required this.step,
    required this.total,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step $step of $total',
          style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
        ),
      ],
    );
  }
}
