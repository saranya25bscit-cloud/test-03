import 'package:flutter/material.dart';
import '../data/lessons_data_b.dart';
import '../data/stories_data.dart';
import '../models/lesson.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import 'lesson_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final StorageService storage;
  final AudioService audio;
  final ValueChanged<int> onJumpToTab;

  const HomeScreen({
    super.key,
    required this.storage,
    required this.audio,
    required this.onJumpToTab,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = storage.progress;
    final completed = progress.lessonScores.length + progress.storyScores.length;
    final totalItems = allLessons.length + allStories.length;
    final nextLesson = allLessons.firstWhere(
      (l) => !progress.lessonScores.containsKey(l.id),
      orElse: () => allLessons.first,
    );
    final tip = storage.buildSuggestions(allLessons).first;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [Color(0xFF4F46E5), Color(0xFF0D9488)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daily Listening Assistant',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Practice English with confidence every day',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _HeroPill(label: '$completed / $totalItems done'),
                  _HeroPill(
                    label: progress.totalAnswered == 0
                        ? 'Accuracy: —'
                        : 'Accuracy: ${progress.accuracy.round()}%',
                  ),
                  _HeroPill(label: 'Streak: ${progress.currentStreak}'),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF312E81),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonDetailScreen(
                        lesson: nextLesson,
                        storage: storage,
                        audio: audio,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: Text('Continue: ${nextLesson.category}'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(Icons.auto_awesome, color: theme.colorScheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Coach Tip',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(tip, style: theme.textTheme.bodySmall?.copyWith(height: 1.45)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Quick Access',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.45,
          children: [
            _QuickTile(
              icon: Icons.forum_outlined,
              title: '24 Topics',
              subtitle: 'Real-life audio',
              color: AppTheme.seedIndigo,
              onTap: () => onJumpToTab(1),
            ),
            _QuickTile(
              icon: Icons.menu_book_outlined,
              title: '5 Stories',
              subtitle: '20 new words',
              color: AppTheme.accentTeal,
              onTap: () => onJumpToTab(2),
            ),
            _QuickTile(
              icon: Icons.quiz_outlined,
              title: 'Smart Quiz',
              subtitle: '3 skill levels',
              color: AppTheme.warningAmber,
              onTap: () => onJumpToTab(3),
            ),
            _QuickTile(
              icon: Icons.insights_outlined,
              title: 'Progress',
              subtitle: 'Scores & streaks',
              color: AppTheme.successGreen,
              onTap: () => onJumpToTab(4),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Featured Lessons',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        ...allLessons.take(4).map((lesson) {
          final rec = progress.lessonScores[lesson.id];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: Text(lesson.icon, style: const TextStyle(fontSize: 28)),
                title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('${lesson.category} • ${lesson.level.label}'),
                trailing: Text(
                  rec != null ? '${rec.bestScore}/${rec.totalQuestions}' : lesson.duration,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: rec != null ? AppTheme.successGreen : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonDetailScreen(
                        lesson: lesson,
                        storage: storage,
                        audio: audio,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _HeroPill extends StatelessWidget {
  final String label;
  const _HeroPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
