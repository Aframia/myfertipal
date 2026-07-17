import 'package:flutter/material.dart';
import '../../models/quick_action.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/consultation_card.dart';
import '../../widgets/greeting_header.dart';
import '../../widgets/quick_actions_section.dart';
import '../../widgets/tip_card.dart';
import '../../widgets/today_glance_card.dart';
 ///home screen.dart
/// The main Home screen of the fertility-tracking app.
///
/// This screen is intentionally kept as a thin composition layer: all
/// visual pieces live in `widgets/`, and this file only wires up state
/// and callbacks. That keeps it easy to test and to swap in real data
/// sources (e.g. a Bloc/Provider/Riverpod layer) later.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
 
  // In a production app this would come from a repository / view-model.
  final String _userName = 'Amaka';
  final int _notificationCount = 3;
  final int _cycleDay = 12;
  final int _cycleLength = 28;
  int _waterCups = 4;
  final int _waterGoal = 8;
 
  late final List<QuickAction> _quickActions = [
    QuickAction(
      label: 'Log symptoms',
      icon: Icons.water_drop_rounded,
      iconColor: AppColors.pinkAccent,
      backgroundColor: AppColors.pinkSurface,
      onTap: () => _showSnack('Log symptoms'),
    ),
    QuickAction(
      label: 'Mood',
      icon: Icons.sentiment_satisfied_alt_rounded,
      iconColor: AppColors.amberIcon,
      backgroundColor: AppColors.amberSurface,
      onTap: () => _showSnack('Log mood'),
    ),
    QuickAction(
      label: 'Water intake',
      subtitle: '$_waterCups/$_waterGoal cups',
      icon: Icons.local_drink_rounded,
      iconColor: AppColors.blueIcon,
      backgroundColor: AppColors.blueSurface,
      onTap: _logWater,
    ),
    QuickAction(
      label: 'Medication',
      subtitle: '1 reminder',
      icon: Icons.medication_rounded,
      iconColor: AppColors.purpleIcon,
      backgroundColor: AppColors.purpleSurface,
      onTap: () => _showSnack('Medication reminders'),
    ),
  ];
 
  void _logWater() {
    setState(() {
      if (_waterCups < _waterGoal) _waterCups++;
    });
    _showSnack('Water intake: $_waterCups/$_waterGoal cups');
  }
 
  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primaryDark,
        ),
      );
  }
 
  @override
  Widget build(BuildContext context) {
    // Rebuild quick actions each build so the water-intake subtitle
    // stays in sync with state.
    final quickActions = [
      _quickActions[0],
      _quickActions[1],
      QuickAction(
        label: 'Water intake',
        subtitle: '$_waterCups/$_waterGoal cups',
        icon: Icons.local_drink_rounded,
        iconColor: AppColors.blueIcon,
        backgroundColor: AppColors.blueSurface,
        onTap: _logWater,
      ),
      _quickActions[3],
    ];
 
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            await Future.delayed(const Duration(milliseconds: 600));
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              GreetingHeader(
                userName: _userName,
                notificationCount: _notificationCount,
                onNotificationTap: () => _showSnack('Notifications'),
                onAvatarTap: () => _showSnack('Profile'),
              ),
              const SizedBox(height: AppSpacing.lg),
              TodayGlanceCard(
                cycleDay: _cycleDay,
                cycleLength: _cycleLength,
                fertilityStatus: 'High fertility',
                ovulationChance: OvulationChance.high,
                bannerTitle:
                    'Your body is preparing to release an egg. Great time to have intercourse.',
                bannerSubtitle: 'Learn more',
                onViewCalendar: () => _showSnack('View calendar'),
                onLearnMore: () => _showSnack('Learn more'),
              ),
              const SizedBox(height: AppSpacing.lg),
              QuickActionsSection(
                actions: quickActions,
                onEdit: () => _showSnack('Edit quick actions'),
              ),
              const SizedBox(height: AppSpacing.lg),
              TipCard(
                title: "Today's tip",
                message:
                    'Include more leafy vegetables and healthy fats in your diet.',
                onTap: () => _showSnack("Today's tip"),
              ),
              const SizedBox(height: AppSpacing.lg),
              ConsultationCard(
                title: 'Need personalised guidance?',
                subtitle:
                    'Speak with a fertility specialist from the comfort of your home.',
                buttonLabel: 'Book a Consultation',
                onBook: () => _showSnack('Book a consultation'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentNavIndex,
        onTabSelected: (index) => setState(() => _currentNavIndex = index),
        onAddTap: () => _showSnack('Add entry'),
      ),
    );
  }
}