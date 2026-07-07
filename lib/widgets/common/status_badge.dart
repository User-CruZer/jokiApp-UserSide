import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final double fontSize;

  const StatusBadge({super.key, required this.status, this.fontSize = 11});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        _label,
        style: TextStyle(
          color: _textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String get _label {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'confirmed':
        return 'Dikonfirmasi';
      case 'accepted':
        return 'Diterima';
      case 'in_progress':
        return 'Proses';
      case 'completed':
        return 'Selesai';
      case 'cancelled':
        return 'Batal';
      case 'disputed':
        return 'Dispute';
      case 'active':
        return 'Aktif';
      case 'suspended':
        return 'Ditangguhkan';
      case 'banned':
        return 'Diblokir';
      case 'available':
        return 'Tersedia';
      case 'busy':
        return 'Sibuk';
      case 'offline':
        return 'Offline';
      default:
        return status;
    }
  }

  Color get _backgroundColor {
    switch (status) {
      case 'pending':
      case 'available':
        return AppTheme.warningColor.withAlpha(30);
      case 'confirmed':
      case 'accepted':
        return AppTheme.infoColor.withAlpha(30);
      case 'in_progress':
      case 'busy':
        return AppTheme.primaryColor.withAlpha(30);
      case 'completed':
      case 'active':
        return AppTheme.successColor.withAlpha(30);
      case 'cancelled':
      case 'suspended':
      case 'banned':
      case 'offline':
        return AppTheme.errorColor.withAlpha(30);
      case 'disputed':
        return Colors.purple.withAlpha(30);
      default:
        return AppTheme.textMuted.withAlpha(30);
    }
  }

  Color get _textColor {
    switch (status) {
      case 'pending':
      case 'available':
        return AppTheme.warningColor;
      case 'confirmed':
      case 'accepted':
        return AppTheme.infoColor;
      case 'in_progress':
      case 'busy':
        return AppTheme.primaryColor;
      case 'completed':
      case 'active':
        return AppTheme.successColor;
      case 'cancelled':
      case 'suspended':
      case 'banned':
      case 'offline':
        return AppTheme.errorColor;
      case 'disputed':
        return Colors.purple;
      default:
        return AppTheme.textMuted;
    }
  }
}
