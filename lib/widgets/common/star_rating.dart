import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  final bool interactive;
  final ValueChanged<double>? onRatingChanged;

  const StarRating({
    super.key,
    required this.rating,
    this.size = 20,
    this.interactive = false,
    this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (interactive) {
      return _InteractiveStarRating(
        rating: rating,
        size: size,
        onRatingChanged: onRatingChanged,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return Icon(
          starIndex <= rating
              ? Icons.star
              : (starIndex - 0.5 <= rating
                  ? Icons.star_half
                  : Icons.star_border),
          color: AppTheme.primaryColor,
          size: size,
        );
      }),
    );
  }
}

class _InteractiveStarRating extends StatefulWidget {
  final double rating;
  final double size;
  final ValueChanged<double>? onRatingChanged;

  const _InteractiveStarRating({
    required this.rating,
    required this.size,
    this.onRatingChanged,
  });

  @override
  State<_InteractiveStarRating> createState() => _InteractiveStarRatingState();
}

class _InteractiveStarRatingState extends State<_InteractiveStarRating> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.rating;
  }

  @override
  void didUpdateWidget(_InteractiveStarRating oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rating != widget.rating) {
      _currentRating = widget.rating;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return GestureDetector(
          onTap: () {
            setState(() {
              _currentRating = starIndex.toDouble();
            });
            widget.onRatingChanged?.call(starIndex.toDouble());
          },
          child: Icon(
            starIndex <= _currentRating
                ? Icons.star
                : Icons.star_border,
            color: AppTheme.primaryColor,
            size: widget.size,
          ),
        );
      }),
    );
  }
}
