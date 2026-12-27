import 'package:flutter/material.dart';
import '../data/lessons_data_b.dart';
import '../data/stories_data.dart';
import '../models/lesson.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  final StorageService storage;

  const ProgressScreen({super.key, required this.storage});

  static const List<Map<String, String>> _dailyTasks = [
    {'id': 'listen', 'label': 'Listen to 1 clip with transcript hidden'},
    {'id': 'vocab', 'label': 'Tap & pronounce 3 new vocabulary words'},
    {'id': 'quiz', 'label': 'Complete 1 listening quiz today'},
    {'id': 'retell', 'label': 'Summarize what you heard aloud'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = storage.progress;
    final totalDone = p.lessonScores.length + p.storyScores.length;
    final totalItems = allLessons.length + allStories.length;
    final suggestions = storage.buildSuggestions(allLessons);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _StatCard(label: 'Completed', value: '$totalDone/$totalItems')),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                label: 'Accuracy',
                value: p.totalAnswered == 0 ? '—' : '${p.accuracy.round()}%',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: _StatCard(label: 'Words', value: '${p.learnedWords.length}')),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Progress by Level',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                ...DifficultyLevel.values.map((level) {
                  final list = allLessons.where((l) => l.level == level).toList();
                  final done = list.where((l) => p.lessonScores.containsKey(l.id)).length;
                  final ratio = list.isEmpty ? 0.0 : done / list.length;
                  final color = AppTheme.levelColor(level.label);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(level.label, style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text('$done / ${list.length} lessons'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 8,
                            color: color,
                            backgroundColor: color.withValues(alpha: 0.14),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Listening Checklist',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                ..._dailyTasks.map(
                  (task) => CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: p.dailyChecklist.contains(task['id']),
                    title: Text(task['label']!, style: theme.textTheme.bodyMedium),
                    onChanged: (_) => storage.toggleDailyTask(task['id']!),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_awesome, color: theme.colorScheme.primary, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Personalized Suggestions',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...suggestions.map(
                  (tip) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('→ ', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                        Expanded(child: Text(tip, style: theme.textTheme.bodySmall?.copyWith(height: 1.4))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Reset all progress?'),
                content: const Text('This will clear saved quiz scores, streaks, and learned words.'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                  FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reset')),
                ],
              ),
            );
            if (confirm == true) {
              await storage.resetAll();
            }
          },
          icon: const Icon(Icons.delete_outline, color: AppTheme.errorRed),
          label: const Text('Reset Progress', style: TextStyle(color: AppTheme.errorRed)),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
