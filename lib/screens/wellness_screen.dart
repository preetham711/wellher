import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/mood_selector.dart';
import '../widgets/support_card.dart';
import '../widgets/activity_card.dart';
import 'breathing_exercise_screen.dart';

class WellnessScreen extends StatefulWidget {
  const WellnessScreen({super.key});

  @override
  State<WellnessScreen> createState() => _WellnessScreenState();
}

class _WellnessScreenState extends State<WellnessScreen> {
  int? selectedMood;

  final List<Map<String, dynamic>> moodOptions = [
    {'icon': Icons.sentiment_very_satisfied, 'label': 'Great', 'value': 4, 'color': AppColors.orange},
    {'icon': Icons.sentiment_satisfied, 'label': 'Good', 'value': 3, 'color': AppColors.warning},
    {'icon': Icons.sentiment_neutral, 'label': 'Okay', 'value': 2, 'color': AppColors.success},
    {'icon': Icons.sentiment_dissatisfied, 'label': 'Low', 'value': 1, 'color': AppColors.error},
  ];

  final List<Map<String, dynamic>> stressSupport = [
    {
      'title': 'Quick Calm Technique',
      'subtitle': '4-7-8 breathing exercise',
      'icon': Icons.air,
      'color': AppColors.pastelBlue,
      'action': 'Start',
    },
    {
      'title': 'Self-Compassion Guide',
      'subtitle': 'Be kind to yourself',
      'icon': Icons.favorite_outline,
      'color': AppColors.softPink,
      'action': 'Read',
    },
  ];

  final List<Map<String, dynamic>> mindfulnessActivities = [
    {
      'title': 'Guided Breathing',
      'duration': '5 min',
      'icon': Icons.air,
      'color': AppColors.pastelBlue,
    },
    {
      'title': 'Meditation',
      'duration': '10 min',
      'icon': Icons.self_improvement,
      'color': AppColors.lavender,
    },
    {
      'title': 'Calming Music',
      'duration': '15 min',
      'icon': Icons.music_note,
      'color': AppColors.softPink,
    },
    {
      'title': 'Gratitude Journal',
      'duration': '',
      'icon': Icons.favorite_outline,
      'color': AppColors.success,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Mental Wellness'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Mood Check-in Section
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.all(AppSpacing.lg),
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How are you feeling today?',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Check in with your emotions',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: moodOptions.map((mood) => MoodSelector(
                        icon: mood['icon'],
                        label: mood['label'],
                        value: mood['value'],
                        color: mood['color'],
                        isSelected: selectedMood == mood['value'],
                        onTap: () {
                          setState(() {
                            selectedMood = mood['value'];
                          });
                        },
                      )).toList(),
                    ),
                  ),
                ],
              ),
            ),
            
            // Stress & Anxiety Support
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Stress & Anxiety Support',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  
                  ...stressSupport.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: SupportCard(
                      title: item['title'],
                      subtitle: item['subtitle'],
                      icon: item['icon'],
                      color: item['color'],
                      action: item['action'],
                      onTap: () {
                        if (item['title'] == 'Quick Calm Technique') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BreathingExerciseScreen(),
                            ),
                          );
                        }
                      },
                    ),
                  )).toList(),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Mindfulness Activities
                  const Text(
                    'Mindfulness Activities',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: mindfulnessActivities.length,
                    itemBuilder: (context, index) {
                      final activity = mindfulnessActivities[index];
                      return ActivityCard(
                        title: activity['title'],
                        duration: activity['duration'],
                        icon: activity['icon'],
                        color: activity['color'],
                        onTap: () {
                          if (activity['title'] == 'Guided Breathing') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const BreathingExerciseScreen(),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}