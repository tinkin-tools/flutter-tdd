import 'package:flutter/material.dart';
import 'package:mobile_app/data/models/models.dart';

class StatusChipWidget extends StatelessWidget {
  final StatusEnum status;

  const StatusChipWidget({super.key, required this.status});

  Color getColor(ThemeData theme) {
    switch (status) {
      case StatusEnum.todo:
        return theme.colorScheme.primaryContainer;
      case StatusEnum.inProgress:
        return Colors.yellow.withValues(alpha: 0.5);
      case StatusEnum.done:
        return Colors.green.withValues(alpha: 0.5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: getColor(theme),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.displayName,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
