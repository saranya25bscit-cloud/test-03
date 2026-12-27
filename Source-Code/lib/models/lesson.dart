enum DifficultyLevel { beginner, intermediate, advanced }

extension DifficultyLabel on DifficultyLevel {
  String get label {
    switch (this) {
      case DifficultyLevel.beginner:
        return 'Beginner';
      case DifficultyLevel.intermediate:
        return 'Intermediate';
      case DifficultyLevel.advanced:
        return 'Advanced';
    }
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class VocabItem {
  final String word;
  final String meaning;
  final String example;

  const VocabItem({
    required this.word,
    required this.meaning,
    this.example = '',
  });
}

class Lesson {
  final String id;
  final String title;
  final String category;
  final DifficultyLevel level;
  final String duration;
  final String icon;
  final String summary;
  final String script;
  final List<VocabItem> vocab;
  final List<QuizQuestion> questions;

  const Lesson({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.duration,
    required this.icon,
    required this.summary,
    required this.script,
    required this.vocab,
    required this.questions,
  });
}

class StoryItem {
  final String id;
  final int day;
  final String title;
  final DifficultyLevel level;
  final String duration;
  final String summary;
  final String text;
  final List<VocabItem> vocab;
  final List<QuizQuestion> questions;

  const StoryItem({
    required this.id,
    required this.day,
    required this.title,
    required this.level,
    required this.duration,
    required this.summary,
    required this.text,
    required this.vocab,
    required this.questions,
  });
}

class AttemptRecord {
  final int bestScore;
  final int totalQuestions;
  final int attempts;

  const AttemptRecord({
    required this.bestScore,
    required this.totalQuestions,
    required this.attempts,
  });

  Map<String, dynamic> toJson() => {
        'bestScore': bestScore,
        'totalQuestions': totalQuestions,
        'attempts': attempts,
      };

  factory AttemptRecord.fromJson(Map<String, dynamic> json) => AttemptRecord(
        bestScore: (json['bestScore'] as num?)?.toInt() ?? 0,
        totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
        attempts: (json['attempts'] as num?)?.toInt() ?? 0,
      );
}

class UserProgress {
  final Map<String, AttemptRecord> lessonScores;
  final Map<String, AttemptRecord> storyScores;
  final Set<String> learnedWords;
  final Set<String> dailyChecklist;
  final int totalAnswered;
  final int totalCorrect;
  final int currentStreak;
  final int bestStreak;
  final bool darkMode;

  const UserProgress({
    this.lessonScores = const {},
    this.storyScores = const {},
    this.learnedWords = const {},
    this.dailyChecklist = const {},
    this.totalAnswered = 0,
    this.totalCorrect = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.darkMode = false,
  });

  double get accuracy =>
      totalAnswered == 0 ? 0.0 : (totalCorrect / totalAnswered) * 100;

  UserProgress copyWith({
    Map<String, AttemptRecord>? lessonScores,
    Map<String, AttemptRecord>? storyScores,
    Set<String>? learnedWords,
    Set<String>? dailyChecklist,
    int? totalAnswered,
    int? totalCorrect,
    int? currentStreak,
    int? bestStreak,
    bool? darkMode,
  }) =>
      UserProgress(
        lessonScores: lessonScores ?? this.lessonScores,
        storyScores: storyScores ?? this.storyScores,
        learnedWords: learnedWords ?? this.learnedWords,
        dailyChecklist: dailyChecklist ?? this.dailyChecklist,
        totalAnswered: totalAnswered ?? this.totalAnswered,
        totalCorrect: totalCorrect ?? this.totalCorrect,
        currentStreak: currentStreak ?? this.currentStreak,
        bestStreak: bestStreak ?? this.bestStreak,
        darkMode: darkMode ?? this.darkMode,
      );

  Map<String, dynamic> toJson() => {
        'lessonScores':
            lessonScores.map((key, value) => MapEntry(key, value.toJson())),
        'storyScores':
            storyScores.map((key, value) => MapEntry(key, value.toJson())),
        'learnedWords': learnedWords.toList(),
        'dailyChecklist': dailyChecklist.toList(),
        'totalAnswered': totalAnswered,
        'totalCorrect': totalCorrect,
        'currentStreak': currentStreak,
        'bestStreak': bestStreak,
        'darkMode': darkMode,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final lRaw = (json['lessonScores'] as Map<String, dynamic>?) ?? {};
    final sRaw = (json['storyScores'] as Map<String, dynamic>?) ?? {};
    return UserProgress(
      lessonScores: lRaw.map(
        (k, v) => MapEntry(k, AttemptRecord.fromJson(v as Map<String, dynamic>)),
      ),
      storyScores: sRaw.map(
        (k, v) => MapEntry(k, AttemptRecord.fromJson(v as Map<String, dynamic>)),
      ),
      learnedWords: ((json['learnedWords'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toSet(),
      dailyChecklist: ((json['dailyChecklist'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toSet(),
      totalAnswered: (json['totalAnswered'] as num?)?.toInt() ?? 0,
      totalCorrect: (json['totalCorrect'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
      darkMode: json['darkMode'] as bool? ?? false,
    );
  }
}
