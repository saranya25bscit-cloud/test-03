import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../theme/app_theme.dart';

class QuizQuestionCard extends StatelessWidget {
  final int index;
  final QuizQuestion question;
  final int? selectedOption;
  final ValueChanged<int> onSelect;

  const QuizQuestionCard({
    super.key,
    required this.index,
    required this.question,
    required this.selectedOption,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final answered = selectedOption != null;
    final isCorrect = answered && selectedOption == question.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${index + 1}. ${question.question}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(question.options.length, (optIdx) {
              Color? borderColor;
              Color? bgColor;
              IconData? trailingIcon;

              if (answered) {
                if (optIdx == question.correctIndex) {
                  borderColor = AppTheme.successGreen;
                  bgColor = AppTheme.successGreen.withValues(alpha: 0.12);
                  trailingIcon = Icons.check_circle;
                } else if (optIdx == selectedOption) {
                  borderColor = AppTheme.errorRed;
                  bgColor = AppTheme.errorRed.withValues(alpha: 0.12);
                  trailingIcon = Icons.cancel;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: answered ? null : () => onSelect(optIdx),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: borderColor ?? theme.dividerColor.withValues(alpha: 0.4),
                        width: borderColor != null ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${String.fromCharCode(65 + optIdx)}. ',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            question.options[optIdx],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                        if (trailingIcon != null)
                          Icon(
                            trailingIcon,
                            size: 20,
                            color: optIdx == question.correctIndex
                                ? AppTheme.successGreen
                                : AppTheme.errorRed,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (answered) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: (isCorrect ? AppTheme.successGreen : AppTheme.errorRed)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${isCorrect ? 'Correct! ' : 'Good try. '}${question.explanation}',
                  style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
