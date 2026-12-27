import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lesson.dart';

class StorageService extends ChangeNotifier {
  static const String _key = 'listenly_user_progress_v1';

  UserProgress _progress = const UserProgress();
  UserProgress get progress => _progress;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        _progress = UserProgress.fromJson(decoded);
        notifyListeners();
      }
    } catch (_) {
      // Keep default empty progress if stored JSON is unreadable.
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(_progress.toJson()));
    } catch (_) {}
  }

  Future<void> toggleDarkMode() async {
    _progress = _progress.copyWith(darkMode: !_progress.darkMode);
    notifyListeners();
    await _save();
  }

  Future<void> recordQuestionResult({required bool isCorrect}) async {
    final nextStreak = isCorrect ? _progress.currentStreak + 1 : 0;
    final nextBest =
        nextStreak > _progress.bestStreak ? nextStreak : _progress.bestStreak;
    _progress = _progress.copyWith(
      totalAnswered: _progress.totalAnswered + 1,
      totalCorrect: _progress.totalCorrect + (isCorrect ? 1 : 0),
      currentStreak: nextStreak,
      bestStreak: nextBest,
    );
    notifyListeners();
    await _save();
  }

  Future<void> saveLessonScore(String id, int score, int total) async {
    final map = Map<String, AttemptRecord>.from(_progress.lessonScores);
    final prev = map[id];
    map[id] = AttemptRecord(
      bestScore: prev == null ? score : (score > prev.bestScore ? score : prev.bestScore),
      totalQuestions: total,
      attempts: (prev?.attempts ?? 0) + 1,
    );
    _progress = _progress.copyWith(lessonScores: map);
    notifyListeners();
    await _save();
  }

  Future<void> saveStoryScore(String id, int score, int total) async {
    final map = Map<String, AttemptRecord>.from(_progress.storyScores);
    final prev = map[id];
    map[id] = AttemptRecord(
      bestScore: prev == null ? score : (score > prev.bestScore ? score : prev.bestScore),
      totalQuestions: total,
      attempts: (prev?.attempts ?? 0) + 1,
    );
    _progress = _progress.copyWith(storyScores: map);
    notifyListeners();
    await _save();
  }

  Future<void> markWordLearned(String wordKey) async {
    final next = Set<String>.from(_progress.learnedWords)..add(wordKey);
    _progress = _progress.copyWith(learnedWords: next);
    notifyListeners();
    await _save();
  }

  Future<void> toggleDailyTask(String taskId) async {
    final next = Set<String>.from(_progress.dailyChecklist);
    if (next.contains(taskId)) {
      next.remove(taskId);
    } else {
      next.add(taskId);
    }
    _progress = _progress.copyWith(dailyChecklist: next);
    notifyListeners();
    await _save();
  }

  Future<void> resetAll() async {
    _progress = UserProgress(darkMode: _progress.darkMode);
    notifyListeners();
    await _save();
  }

  List<String> buildSuggestions(List<Lesson> lessons) {
    final tips = <String>[];
    if (_progress.lessonScores.isEmpty && _progress.storyScores.isEmpty) {
      tips.add(
        'Start with a Beginner lesson like "Catching Up After Class" at 1.0x speed with the transcript hidden.',
      );
      tips.add(
        'Listen once for the main idea, then replay to catch exact names, numbers, and times.',
      );
    } else {
      final weak = lessons.where((l) {
        final rec = _progress.lessonScores[l.id];
        return rec != null && rec.bestScore < l.questions.length;
      }).toList();
      if (weak.isNotEmpty) {
        tips.add(
          'Revisit "${weak.first.title}" at 0.8x speed to catch the details you missed.',
        );
      }
      if (_progress.accuracy >= 85) {
        tips.add(
          'Strong accuracy (${_progress.accuracy.round()}%)! Challenge yourself at 1.2x playback speed on Advanced clips.',
        );
      } else if (_progress.accuracy < 60 && _progress.totalAnswered >= 3) {
        tips.add(
          'Slow playback to 0.8x and focus on keywords like dates, prices, and action verbs.',
        );
      }
      if (_progress.bestStreak >= 5) {
        tips.add(
          'Great focus — your best streak is ${_progress.bestStreak} correct answers in a row!',
        );
      }
    }
    tips.add(
      'After each clip, pause and summarize what you heard aloud in one simple sentence.',
    );
    return tips;
  }
}
