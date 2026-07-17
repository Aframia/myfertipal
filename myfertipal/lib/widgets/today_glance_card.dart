import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'cycle_progress_ring.dart';

enum OvulationChance { low, medium, high }

extension _OvulationChanceX on OvulationChance {
  String get label {
    switch (this) {
      case OvulationChance.low:
        return 'Low';
      case OvulationChance.medium:
        return 'Medium';
      case OvulationChance.high:
        return 'High';
    }
  }
}

/// The primary "Today at a glance" card: cycle-day ring, fertility
/// status, ovulation chance pill, and an informational banner.
class TodayGlanceCard extends StatelessWidget {
  final int cycleDay;
  final int cycleLength;
  final String fertilityStatus;
  final OvulationChance ovulationChance;
  final String bannerTitle;
  final String bannerSubtitle;
  final VoidCallback? onViewCalendar;
  final VoidCallback? onLearnMore;

  const TodayGlanceCard({
    super.key,
    required this.cycleDay,
    required this.cycleLength,
    required this.fertilityStatus,
    required this.ovulationChance,
    required this.bannerTitle,
    required this.bannerSubtitle,
    this.onViewCalendar,
    this.onLearnMore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadii.card),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Today at a glance',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              _ViewCalendarChip(onTap: onViewCalendar),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 340;
              final ring = CycleProgressRing(
                currentDay: cycleDay,
                totalDays: cycleLength,
                size: isNarrow ? 160 : 180,
              );
              final info = _FertilityInfo(
                status: fertilityStatus,
                chance: ovulationChance,
              );

              if (isNarrow) {
                return Column(
                  children: [
                    ring,
                    const SizedBox(height: AppSpacing.md),
                    info,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ring,
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: info),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          _InfoBanner(
            title: bannerTitle,
            subtitle: bannerSubtitle,
            onTap: onLearnMore,
          ),
        ],
      ),
    );
  }
}

class _ViewCalendarChip extends StatelessWidget {
  final VoidCallback? onTap;
  const _ViewCalendarChip({this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primarySurface,
      borderRadius: BorderRadius.circular(AppRadii.chip),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.chip),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.calendar_today_rounded,
                  size: 16, color: AppColors.primary),
              SizedBox(width: 6),
              Text(
                'View calendar',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 2),
              Icon(Icons.chevron_right_rounded,
                  size: 16, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _FertilityInfo extends StatelessWidget {
  final String status;
  final OvulationChance chance;

  const _FertilityInfo({required this.status, required this.chance});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          status,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        Row(
          children: const [
            Text(
              'today',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
                height: 1.2,
              ),
            ),
            SizedBox(width: 4),
            Text('💕', style: TextStyle(fontSize: 20)),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Chance of ovulation',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primarySurface,
            borderRadius: BorderRadius.circular(AppRadii.chip),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_upward_rounded,
                    size: 12, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Text(
                chance.label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _InfoBanner({required this.title, required this.subtitle, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryPale,
      borderRadius: BorderRadius.circular(AppRadii.small),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.small),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text('🥚', style: TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            size: 16, color: AppColors.primary),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}