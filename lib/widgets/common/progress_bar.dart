import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class AppProgressBar extends StatelessWidget {
  final int percentage;
  final bool showLabel;

  const AppProgressBar({
    super.key,
    required this.percentage,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              '$percentage%',
              style: TextStyle(
                color: _barColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: AppTheme.surfaceLight,
            valueColor: AlwaysStoppedAnimation<Color>(_barColor),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Color get _barColor {
    if (percentage >= 100) return AppTheme.successColor;
    if (percentage >= 50) return AppTheme.primaryColor;
    return AppTheme.warningColor;
  }
}
