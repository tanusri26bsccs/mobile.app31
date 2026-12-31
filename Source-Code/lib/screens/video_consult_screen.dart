import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class VideoConsultScreen extends StatefulWidget {
  const VideoConsultScreen({
    super.key,
    required this.roomName,
    required this.petName,
    required this.participantLabel,
  });

  final String roomName;
  final String petName;
  final String participantLabel;

  String get meetingUrl {
    final safeRoom = roomName
        .replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '-')
        .replaceAll(RegExp(r'-+'), '-');
    return 'https://meet.jit.si/PawCare-$safeRoom';
  }

  @override
  State<VideoConsultScreen> createState() => _VideoConsultScreenState();
}

class _VideoConsultScreenState extends State<VideoConsultScreen> {
  bool _inCall = false;
  bool _micMuted = false;
  bool _cameraOff = false;

  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: widget.meetingUrl));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Jitsi Meet link copied to clipboard!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Video Consultation')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: _inCall
                  ? colors.primaryContainer
                  : colors.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      child: Icon(
                        _inCall
                            ? Icons.videocam
                            : Icons.video_call_outlined,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _inCall ? 'Connected to Jitsi Room' : 'Ready to Join',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pet: ${widget.petName} • ${widget.participantLabel}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (_inCall) ...[
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton.filledTonal(
                            tooltip: _micMuted ? 'Unmute Mic' : 'Mute Mic',
                            onPressed: () =>
                                setState(() => _micMuted = !_micMuted),
                            icon: Icon(
                              _micMuted ? Icons.mic_off : Icons.mic,
                            ),
                          ),
                          const SizedBox(width: 14),
                          IconButton.filledTonal(
                            tooltip:
                                _cameraOff ? 'Turn Camera On' : 'Turn Camera Off',
                            onPressed: () =>
                                setState(() => _cameraOff = !_cameraOff),
                            icon: Icon(
                              _cameraOff
                                  ? Icons.videocam_off
                                  : Icons.videocam,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jitsi Meet Link',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      widget.meetingUrl,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _copyLink,
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy Jitsi Meeting Link'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: _inCall
                    ? FilledButton.styleFrom(
                        backgroundColor: colors.error,
                        foregroundColor: colors.onError,
                      )
                    : null,
                onPressed: () => setState(() => _inCall = !_inCall),
                icon: Icon(_inCall ? Icons.call_end : Icons.video_call),
                label: Text(
                  _inCall
                      ? 'End Consultation'
                      : 'Start Jitsi Video Consultation',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
