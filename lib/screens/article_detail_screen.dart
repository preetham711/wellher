import 'package:flutter/material.dart';
import '../constants/colors.dart';

class ArticleDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final Color categoryColor;
  final int readTime;
  final String content;

  const ArticleDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.categoryColor,
    required this.readTime,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          category,
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Bookmark functionality
            },
            icon: const Icon(Icons.bookmark_outline),
          ),
          IconButton(
            onPressed: () {
              // Share functionality
            },
            icon: const Icon(Icons.share_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category and Read Time
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                  ),
                  child: Text(
                    category,
                    style: AppTextStyles.caption.copyWith(
                      color: categoryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$readTime min read',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            // Title
            Text(
              title,
              style: AppTextStyles.heading1.copyWith(fontSize: 28),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Content
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  content,
                  style: AppTextStyles.body.copyWith(
                    height: 1.6,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Like functionality
                    },
                    icon: const Icon(Icons.favorite_outline),
                    label: const Text('Like'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.softPink,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Save functionality
                    },
                    icon: const Icon(Icons.bookmark_outline),
                    label: const Text('Save'),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.lavender),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}