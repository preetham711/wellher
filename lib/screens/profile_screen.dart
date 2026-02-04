import 'package:flutter/material.dart';
import '../constants/colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationsEnabled = true;
  bool highContrast = false;
  bool voiceAssistance = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Section
            Container(
              margin: const EdgeInsets.all(AppSpacing.lg),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.lavender.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 48,
                          color: AppColors.lavender,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      
                      const Text(
                        'Sarah Johnson',
                        style: AppTextStyles.heading3,
                      ),
                      const SizedBox(height: 4),
                      
                      Text(
                        'Working Professional',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SETTINGS',
                    style: AppTextStyles.heading3.copyWith(
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  
                  _buildSettingItem(
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    trailing: Switch(
                      value: notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          notificationsEnabled = value;
                        });
                      },
                      activeColor: AppColors.lavender,
                    ),
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.lock_outline,
                    title: 'Privacy & Data',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
                    onTap: () {},
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Accessibility Section
                  Text(
                    'ACCESSIBILITY',
                    style: AppTextStyles.heading3.copyWith(
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  
                  _buildSettingItem(
                    icon: Icons.language_outlined,
                    title: 'Language',
                    subtitle: 'English',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
                    onTap: () {},
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.text_fields_outlined,
                    title: 'Text Size',
                    subtitle: 'Medium',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
                    onTap: () {},
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.visibility_outlined,
                    title: 'High Contrast Mode',
                    trailing: Switch(
                      value: highContrast,
                      onChanged: (value) {
                        setState(() {
                          highContrast = value;
                        });
                      },
                      activeColor: AppColors.pastelBlue,
                    ),
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.volume_up_outlined,
                    title: 'Voice Assistance',
                    trailing: Switch(
                      value: voiceAssistance,
                      onChanged: (value) {
                        setState(() {
                          voiceAssistance = value;
                        });
                      },
                      activeColor: AppColors.pastelBlue,
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Support Section
                  Text(
                    'SUPPORT',
                    style: AppTextStyles.heading3.copyWith(
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  
                  _buildSettingItem(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
                    onTap: () {},
                  ),
                  
                  _buildSettingItem(
                    icon: Icons.info_outline,
                    title: 'About',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
                    onTap: () {},
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Logout Button
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.error.withOpacity(0.4)),
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.logout, color: AppColors.error),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'Log Out',
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Footer
                  Center(
                    child: Text(
                      'Version 1.0.0',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textLight,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppBorderRadius.sm),
          ),
          child: Icon(icon, color: AppColors.lavender, size: 20),
        ),
        title: Text(title, style: AppTextStyles.body),
        subtitle: subtitle != null 
            ? Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              )
            : null,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}