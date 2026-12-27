import 'package:flutter_test/flutter_test.dart';
import 'package:listenly/data/lessons_data_b.dart';
import 'package:listenly/data/stories_data.dart';
import 'package:listenly/models/lesson.dart';

void main() {
  group('Listenly dataset integrity', () {
    test('contains all 24 listening lessons across 3 levels', () {
      expect(allLessons.length, 24);
      final ids = allLessons.map((l) => l.id).toSet();
      expect(ids.length, 24, reason: 'Every lesson id must be unique');

      for (final level in DifficultyLevel.values) {
        final count = allLessons.where((l) => l.level == level).length;
        expect(count, 8, reason: 'Expected 8 lessons for ${level.label}');
      }
    });

    test('every lesson has valid questions, options, and correctIndex', () {
      for (final lesson in allLessons) {
        expect(lesson.script.trim().isNotEmpty, isTrue);
        expect(lesson.vocab.isNotEmpty, isTrue);
        expect(lesson.questions.length, 3);
        for (final q in lesson.questions) {
          expect(q.options.length, 4);
          expect(q.correctIndex >= 0 && q.correctIndex < q.options.length, isTrue);
          expect(q.explanation.trim().isNotEmpty, isTrue);
        }
      }
    });

    test('contains 5 stories with 20 vocabulary words and valid quizzes', () {
      expect(allStories.length, 5);
      final totalWords = allStories.fold<int>(0, (sum, s) => sum + s.vocab.length);
      expect(totalWords, 20);
      for (final story in allStories) {
        expect(story.questions.length, 3);
        for (final q in story.questions) {
          expect(q.correctIndex >= 0 && q.correctIndex < q.options.length, isTrue);
        }
      }
    });

    test('UserProgress serializes and restores cleanly', () {
      const progress = UserProgress(
        lessonScores: {
          'daily-conversation': AttemptRecord(bestScore: 3, totalQuestions: 3, attempts: 1),
        },
        storyScores: {
          'blue-sketchbook': AttemptRecord(bestScore: 2, totalQuestions: 3, attempts: 2),
        },
        learnedWords: {'blue-sketchbook:sketchbook'},
        dailyChecklist: {'listen'},
        totalAnswered: 6,
        totalCorrect: 5,
        currentStreak: 2,
        bestStreak: 4,
        darkMode: true,
      );

      final restored = UserProgress.fromJson(progress.toJson());
      expect(restored.lessonScores['daily-conversation']?.bestScore, 3);
      expect(restored.storyScores['blue-sketchbook']?.attempts, 2);
      expect(restored.learnedWords.contains('blue-sketchbook:sketchbook'), isTrue);
      expect(restored.accuracy, closeTo(83.33, 0.1));
      expect(restored.darkMode, isTrue);
    });
  });
}
