import 'package:flutter/material.dart';
import '../data/stories_data.dart';
import '../models/lesson.dart';
import '../services/audio_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/audio_player_card.dart';
import '../widgets/quiz_question_card.dart';

class StoriesScreen extends StatelessWidget {
  final StorageService storage;
  final AudioService audio;

  const StoriesScreen({
    super.key,
    required this.storage,
    required this.audio,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: allStories.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'StoryListen — 5-Day Plan',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Short English stories with audio, new vocabulary, and instant quizzes.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          );
        }

        final story = allStories[index - 1];
        final rec = storage.progress.storyScores[story.id];
        final learnedCount = story.vocab
            .where((v) => storage.progress.learnedWords.contains('${story.id}:${v.word}'))
            .length;
        final color = AppTheme.levelColor(story.level.label);

        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _StoryDetailScreen(
                    story: story,
                    storage: storage,
                    audio: audio,
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'DAY ${story.day} • ${story.duration}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          story.level.label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    story.title,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    story.summary,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$learnedCount/${story.vocab.length} words learned',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        rec != null ? 'Best: ${rec.bestScore}/${rec.totalQuestions}' : 'Start →',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: rec != null ? AppTheme.successGreen : theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StoryDetailScreen extends StatefulWidget {
  final StoryItem story;
  final StorageService storage;
  final AudioService audio;

  const _StoryDetailScreen({
    required this.story,
    required this.storage,
    required this.audio,
  });

  @override
  State<_StoryDetailScreen> createState() => _StoryDetailScreenState();
}

class _StoryDetailScreenState extends State<_StoryDetailScreen> {
  final Map<int, int> _answers = {};
  bool _savedScore = false;

  @override
  void dispose() {
    widget.audio.stop();
    super.dispose();
  }

  void _onSelect(int qIdx, int optIdx) {
    if (_answers.containsKey(qIdx)) return;
    final q = widget.story.questions[qIdx];
    setState(() => _answers[qIdx] = optIdx);
    widget.storage.recordQuestionResult(isCorrect: optIdx == q.correctIndex);

    if (_answers.length == widget.story.questions.length && !_savedScore) {
      _savedScore = true;
      var score = 0;
      for (var i = 0; i < widget.story.questions.length; i++) {
        if (_answers[i] == widget.story.questions[i].correctIndex) score++;
      }
      widget.storage.saveStoryScore(widget.story.id, score, widget.story.questions.length);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final story = widget.story;
    return Scaffold(
      appBar: AppBar(title: Text('Day ${story.day} Story')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            story.title,
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          AudioPlayerCard(
            clipId: 'story_${story.id}',
            text: story.text,
            audioService: widget.audio,
          ),
          const SizedBox(height: 18),
          Text(
            'New Words (tap to hear & learn)',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ...story.vocab.map((v) {
            final wordKey = '${story.id}:${v.word}';
            final learned = widget.storage.progress.learnedWords.contains(wordKey);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: Icon(
                    learned ? Icons.check_circle : Icons.volume_up_outlined,
                    color: learned ? AppTheme.successGreen : theme.colorScheme.primary,
                  ),
                  title: Text(v.word, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${v.meaning}\n"${v.example}"'),
                  isThreeLine: true,
                  onTap: () {
                    widget.audio.pronounceWord(v.word);
                    widget.storage.markWordLearned(wordKey);
                    setState(() {});
                  },
                ),
              ),
            );
          }),
          const SizedBox(height: 18),
          Text(
            'Story Quiz',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...List.generate(
            story.questions.length,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: QuizQuestionCard(
                index: i,
                question: story.questions[i],
                selectedOption: _answers[i],
                onSelect: (opt) => _onSelect(i, opt),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
