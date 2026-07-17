import 'package:flutter/material.dart';

/// Represents a single quick-action tile shown in the "Quick actions" grid
/// (e.g. Log symptoms, Mood, Water intake, Medication).
@immutable
class QuickAction {
  final String label;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const QuickAction({
    required this.label,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.onTap,
  });
}