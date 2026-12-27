import 'dart:math';
import 'package:flutter/material.dart';
import '../data/lessons_data_b.dart';
import '../models/lesson.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/audio_player_card.dart';
import '../widgets/quiz_question_card.dart';

class QuizScreen extends StatefulWidget {
  final StorageService storage;
  final AudioService audio;

  const QuizScreen({
    super.key,
    required this.storage,
    required this.audio,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  DifficultyLevel? _selectedLevel;
  Lesson? _activeLesson;
  final Map<int, int> _answers = {};
  bool _saved = false;

  void _startQuickQuiz(DifficultyLevel? level) {
    final pool = level == null
        ? allLessons
        : allLessons.where((l) => l.level == level).toList();
    if (pool.isEmpty) return;
    final pick = pool[Random().nextInt(pool.length)];
    widget.audio.stop();
    setState(() {
      _selectedLevel = level;
      _activeLesson = pick;
      _answers.clear();
      _saved = false;
    });
  }

  void _onSelect(int qIdx, int optIdx) {
    final lesson = _activeLesson;
    if (lesson == null || _answers.containsKey(qIdx)) return;
    setState(() => _answers[qIdx] = optIdx);
    widget.storage.recordQuestionResult(
      isCorrect: optIdx == lesson.questions[qIdx].correctIndex,
    );

    if (_answers.length == lesson.questions.length && !_saved) {
      _saved = true;
      var score = 0;
      for (var i = 0; i < lesson.questions.length; i++) {
        if (_answers[i] == lesson.questions[i].correctIndex) score++;
      }
      widget.storage.saveLessonScore(lesson.id, score, lesson.questions.length);
    }
  }

  @override
  void dispose() {
    widget.audio.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lesson = _activeLesson;

    if (lesson == null) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Smart Listening Quiz',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Pick a difficulty level to launch a random audio-based quiz with instant scoring.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          _LevelCard(
            title: 'Beginner Challenge',
            subtitle: '8 everyday listening topics • Clear pace',
            color: AppTheme.successGreen,
            icon: Icons.sentiment_satisfied_alt,
            onTap: () => _startQuickQuiz(DifficultyLevel.beginner),
          ),
          const SizedBox(height: 12),
          _LevelCard(
            title: 'Intermediate Challenge',
            subtitle: '8 real-world scenarios • Moderate detail',
            color: AppTheme.warningAmber,
            icon: Icons.trending_up,
            onTap: () => _startQuickQuiz(DifficultyLevel.intermediate),
          ),
          const SizedBox(height: 12),
          _LevelCard(
            title: 'Advanced Challenge',
            subtitle: '8 news, interviews & speeches • Fast details',
            color: AppTheme.seedIndigo,
            icon: Icons.workspace_premium_outlined,
            onTap: () => _startQuickQuiz(DifficultyLevel.advanced),
          ),
          const SizedBox(height: 12),
          _LevelCard(
            title: 'Mixed Surprise Clip',
            subtitle: 'Random pick from all 24 Listenly topics',
            color: AppTheme.accentTeal,
            icon: Icons.shuffle,
            onTap: () => _startQuickQuiz(null),
          ),
        ],
      );
    }

    final allDone = _answers.length == lesson.questions.length;
    var score = 0;
    for (var i = 0; i < lesson.questions.length; i++) {
      if (_answers[i] == lesson.questions[i].correctIndex) score++;
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: () {
                widget.audio.stop();
                setState(() => _activeLesson = null);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Levels'),
            ),
            Chip(
              label: Text(lesson.level.label),
              side: BorderSide(color: AppTheme.levelColor(lesson.level.label)),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${lesson.icon} ${lesson.title}',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        Text(
          lesson.category,
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 14),
        AudioPlayerCard(
          clipId: 'quiz_${lesson.id}',
          text: lesson.script,
          audioService: widget.audio,
        ),
        const SizedBox(height: 16),
        ...List.generate(
          lesson.questions.length,
          (i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: QuizQuestionCard(
              index: i,
              question: lesson.questions[i],
              selectedOption: _answers[i],
              onSelect: (opt) => _onSelect(i, opt),
            ),
          ),
        ),
        if (allDone)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quiz Complete: $score / ${lesson.questions.length}',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    score == lesson.questions.length
                        ? 'Outstanding ear! Try the next clip at 1.2x speed.'
                        : 'Good effort! Listen again at 0.8x speed to boost accuracy.',
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => _startQuickQuiz(_selectedLevel),
                    icon: const Icon(Icons.skip_next),
                    label: const Text('Next Random Clip'),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _LevelCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _LevelCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
