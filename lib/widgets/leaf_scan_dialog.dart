import 'package:flutter/material.dart';

import '../theme.dart';
import 'illustrations.dart';
import 'primitives.dart';

enum _ScanStage { ready, scanning, done }

class LeafScanDialog extends StatefulWidget {
  const LeafScanDialog({super.key});

  @override
  State<LeafScanDialog> createState() => _LeafScanDialogState();
}

class _LeafScanDialogState extends State<LeafScanDialog> {
  _ScanStage _stage = _ScanStage.ready;
  int _runId = 0;

  void _startScan() {
    setState(() {
      _runId++;
      _stage = _ScanStage.scanning;
    });
  }

  void _finishScan() {
    if (!mounted || _stage != _ScanStage.scanning) return;
    setState(() => _stage = _ScanStage.done);
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final compact = screen.width < 520;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: compact ? 14 : 24,
        vertical: 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 640,
          maxHeight: screen.height - 40,
        ),
        child: Material(
          color: AppColors.paper,
          borderRadius: BorderRadius.circular(30),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: EdgeInsets.all(compact ? 22 : 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'LEAF SCAN  ·  PREVIEW',
                            style: interStyle(
                              size: 12.5,
                              color: AppColors.leaf,
                              weight: FontWeight.w600,
                              height: 1.4,
                              letterSpacing: 1.6,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Leaf scan preview',
                            style: soraStyle(
                              size: compact ? 25 : 28,
                              height: 1.2,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'Close preview',
                      icon: const Icon(Icons.close_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.panel,
                        foregroundColor: AppColors.ink,
                        minimumSize: const Size(42, 42),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'A quick look at how a leaf check feels. This preview uses a '
                  'sample leaf and runs entirely in your browser.',
                  style: interStyle(
                    size: compact ? 15 : 16,
                    color: AppColors.copy,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 20),
                LeafArtworkFrame(showResult: _stage == _ScanStage.done),
                const SizedBox(height: 20),
                _buildStage(compact),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStage(bool compact) {
    switch (_stage) {
      case _ScanStage.ready:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ready when you are.',
              style: soraStyle(size: compact ? 20 : 22, height: 1.25),
            ),
            const SizedBox(height: 8),
            Text(
              'The sample leaf is loaded. Run the preview to see how a result '
              'is presented — calm, short and easy to read.',
              style: interStyle(
                size: compact ? 15 : 16,
                color: AppColors.copy,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 18),
            PillButton(
              label: 'Run sample scan',
              onPressed: _startScan,
              minWidth: 210,
              height: 52,
            ),
          ],
        );

      case _ScanStage.scanning:
        return TweenAnimationBuilder<double>(
          key: ValueKey('scan-$_runId'),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1700),
          curve: Curves.easeInOut,
          onEnd: _finishScan,
          builder: (context, progress, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Checking the sample leaf…',
                  style: soraStyle(size: compact ? 20 : 22, height: 1.25),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.panelBorder,
                    valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Looking for the patterns the model was trained on.',
                  style: interStyle(
                    size: 14.5,
                    color: AppColors.copyMuted,
                    height: 1.5,
                  ),
                ),
              ],
            );
          },
        );

      case _ScanStage.done:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.only(top: 1),
                  decoration: const BoxDecoration(
                    color: AppColors.tile,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: AppColors.leaf,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'No signs found',
                    style: soraStyle(size: compact ? 21 : 24, height: 1.25),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'The sample leaf looks clear. In the real app, a photo is '
              'compared with the crop-disease model and you get a plain '
              'reading.',
              style: interStyle(
                size: compact ? 15 : 16,
                color: AppColors.copy,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'A screening guide, not a diagnosis.',
              style: interStyle(
                size: 14,
                color: AppColors.copyMuted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                PillButton(
                  label: 'Scan again',
                  onPressed: _startScan,
                  primary: false,
                  minWidth: 160,
                  height: 52,
                ),
                PillButton(
                  label: 'Close',
                  onPressed: () => Navigator.of(context).pop(),
                  minWidth: 140,
                  height: 52,
                ),
              ],
            ),
          ],
        );
    }
  }
}
