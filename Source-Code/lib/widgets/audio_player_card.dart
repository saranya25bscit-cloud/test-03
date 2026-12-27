import 'package:flutter/material.dart';
import '../services/audio_service.dart';

class AudioPlayerCard extends StatefulWidget {
  final String clipId;
  final String text;
  final AudioService audioService;

  const AudioPlayerCard({
    super.key,
    required this.clipId,
    required this.text,
    required this.audioService,
  });

  @override
  State<AudioPlayerCard> createState() => _AudioPlayerCardState();
}

class _AudioPlayerCardState extends State<AudioPlayerCard> {
  bool _showTranscript = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.audioService,
      builder: (context, _) {
        final isPlayingThis = widget.audioService.isSpeaking &&
            widget.audioService.activeId == widget.clipId;
        final speed = widget.audioService.displaySpeed;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isPlayingThis ? Icons.graphic_eq : Icons.headphones,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isPlayingThis
                            ? 'Playing audio at ${speed.toStringAsFixed(1)}x...'
                            : 'Tap Play to listen before reading',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() => _showTranscript = !_showTranscript);
                      },
                      child: Text(_showTranscript ? 'Hide Text' : 'Show Text'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        if (isPlayingThis) {
                          widget.audioService.stop();
                        } else {
                          widget.audioService.speak(widget.clipId, widget.text);
                        }
                      },
                      icon: Icon(isPlayingThis ? Icons.stop : Icons.play_arrow),
                      label: Text(isPlayingThis ? 'Stop' : 'Play Audio'),
                    ),
                    for (final s in [0.8, 1.0, 1.2])
                      ChoiceChip(
                        label: Text('${s}x'),
                        selected: (speed - s).abs() < 0.05,
                        onSelected: (_) {
                          widget.audioService.setSpeedMultiplier(s);
                        },
                      ),
                  ],
                ),
                if (_showTranscript) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      widget.text,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
