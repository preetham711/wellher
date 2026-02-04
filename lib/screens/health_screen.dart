import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/progress_bar.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Health & Wellness'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            // Cycle Tracking Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.softPink.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.calendar_today,
                            color: AppColors.softPink,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cycle Tracking',
                                style: AppTextStyles.heading3.copyWith(fontSize: 16),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Day 12 of 28',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.softPink.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: AppColors.softPink,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    // Progress Bar
                    ProgressBar(
                      progress: 0.43,
                      color: AppColors.softPink,
                      backgroundColor: AppColors.border,
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Follicular phase',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '16 days until period',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.softPink,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppSpacing.lg),
                    
                    Container(
                      height: 1,
                      color: AppColors.border,
                    ),
                    
                    const SizedBox(height: AppSpacing.md),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Today\'s symptoms',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // Add symptom functionality
                          },
                          child: Text(
                            '+ Add',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.softPink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppSpacing.sm),
                    
                    Row(
                      children: [
                        _buildSymptomTag('High energy'),
                        const SizedBox(width: AppSpacing.sm),
                        _buildSymptomTag('Good mood'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Activity & Fitness Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.pastelBlue.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.directions_run,
                            color: AppColors.pastelBlue,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Activity & Fitness',
                                style: AppTextStyles.heading3.copyWith(fontSize: 16),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Today\'s progress',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.pastelBlue.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: AppColors.pastelBlue,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppSpacing.lg),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildFitnessStat('6,234', 'Steps', AppColors.pastelBlue),
                        _buildFitnessStat('24', 'Active min', AppColors.pastelBlue),
                        _buildFitnessStat('320', 'Calories', AppColors.pastelBlue),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Weekly Goals
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Weekly Goals',
                style: AppTextStyles.heading3,
              ),
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            _buildGoalCard(
              'Water intake',
              '7/8 glasses',
              0.87,
              AppColors.pastelBlue,
              Icons.water_drop_outlined,
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            _buildGoalCard(
              'Exercise days',
              '4/5 days',
              0.80,
              AppColors.success,
              Icons.fitness_center_outlined,
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            _buildGoalCard(
              'Sleep quality',
              '6/7 nights',
              0.86,
              AppColors.lavender,
              Icons.bedtime_outlined,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSymptomTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: AppColors.softPink.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppBorderRadius.sm),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: AppColors.softPink,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildFitnessStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: AppTextStyles.heading2.copyWith(
            fontSize: 20,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildGoalCard(String title, String progress, double progressValue, Color color, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  progress,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.add,
                    size: 16,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            ProgressBar(
              progress: progressValue,
              color: color,
              backgroundColor: AppColors.border,
              height: 6,
            ),
          ],
        ),
      ),
    );
  }
}