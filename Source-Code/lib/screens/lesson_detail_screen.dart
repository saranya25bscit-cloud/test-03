import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/audio_player_card.dart';
import '../widgets/quiz_question_card.dart';

class LessonDetailScreen extends StatefulWidget {
  final Lesson lesson;
  final StorageService storage;
  final AudioService audio;

  const LessonDetailScreen({
    super.key,
    required this.lesson,
    required this.storage,
    required this.audio,
  });

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  final Map<int, int> _answers = {};
  bool _savedScore = false;

  @override
  void dispose() {
    widget.audio.stop();
    super.dispose();
  }

  void _onSelect(int qIdx, int optIdx) {
    if (_answers.containsKey(qIdx)) return;
    final question = widget.lesson.questions[qIdx];
    setState(() => _answers[qIdx] = optIdx);
    widget.storage.recordQuestionResult(
      isCorrect: optIdx == question.correctIndex,
    );

    if (_answers.length == widget.lesson.questions.length && !_savedScore) {
      _savedScore = true;
      final score = _calculateScore();
      widget.storage.saveLessonScore(
        widget.lesson.id,
        score,
        widget.lesson.questions.length,
      );
    }
  }

  int _calculateScore() {
    var score = 0;
    for (var i = 0; i < widget.lesson.questions.length; i++) {
      if (_answers[i] == widget.lesson.questions[i].correctIndex) score++;
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lesson = widget.lesson;
    final levelColor = AppTheme.levelColor(lesson.level.label);
    final allDone = _answers.length == lesson.questions.length;
    final score = _calculateScore();

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.category, overflow: TextOverflow.ellipsis),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Text(lesson.icon, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${lesson.level.label} • ${lesson.duration}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: levelColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AudioPlayerCard(
            clipId: lesson.id,
            text: lesson.script,
            audioService: widget.audio,
          ),
          const SizedBox(height: 18),
          Text(
            'Key Vocabulary (tap to hear)',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ...lesson.vocab.map((item) {
            final wordKey = '${lesson.id}:${item.word}';
            final learned = widget.storage.progress.learnedWords.contains(wordKey);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(
                    learned ? Icons.check_circle : Icons.volume_up_outlined,
                    color: learned ? AppTheme.successGreen : theme.colorScheme.primary,
                  ),
                  title: Text(item.word, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(item.meaning),
                  onTap: () {
                    widget.audio.pronounceWord(item.word);
                    widget.storage.markWordLearned(wordKey);
                    setState(() {});
                  },
                ),
              ),
            );
          }),
          const SizedBox(height: 18),
          Text(
            'Comprehension Quiz',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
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
          if (allDone) ...[
            const SizedBox(height: 4),
            Card(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Score: $score / ${lesson.questions.length}',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      score == lesson.questions.length
                          ? 'Perfect score! Try replaying at 1.2x speed for extra challenge.'
                          : 'Nice work! Replay the audio at 0.8x speed to catch missed details.',
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => setState(() {
                        _answers.clear();
                        _savedScore = false;
                      }),
                      icon: const Icon(Icons.replay),
                      label: const Text('Retry Quiz'),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
