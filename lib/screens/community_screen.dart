import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/topic_chip.dart';
import '../widgets/discussion_card.dart';
import 'discussion_detail_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> topics = [
    {'label': 'Mental Health', 'color': AppColors.lavender},
    {'label': 'Pregnancy', 'color': AppColors.softPink},
    {'label': 'Career', 'color': AppColors.pastelBlue},
    {'label': 'Relationships', 'color': AppColors.orange},
  ];

  final List<Map<String, dynamic>> discussions = [
    {
      'title': 'Managing work-life balance as a new mom',
      'category': 'Career',
      'categoryColor': AppColors.pastelBlue,
      'timeAgo': '2h ago',
      'author': 'Anonymous User',
      'replies': 24,
      'likes': 45,
    },
    {
      'title': 'Anyone else struggling with anxiety lately?',
      'category': 'Mental Health',
      'categoryColor': AppColors.lavender,
      'timeAgo': '5h ago',
      'author': 'Community Member',
      'replies': 18,
      'likes': 32,
    },
    {
      'title': 'Best self-care practices that helped you',
      'category': 'Self-Care',
      'categoryColor': AppColors.orange,
      'timeAgo': '1d ago',
      'author': 'WellBeing Enthusiast',
      'replies': 56,
      'likes': 89,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Community'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search discussions...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
              ),
            ),
          ),
          
          // Popular Topics
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Popular Topics',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: AppSpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: topics.map((topic) => Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: TopicChip(
                        label: topic['label'],
                        color: topic['color'],
                        onTap: () {},
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
          
          // Safe Space Card
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.lavender.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.favorite_outline,
                        color: AppColors.lavender,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Safe & Supportive Space',
                            style: AppTextStyles.heading3.copyWith(fontSize: 16),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'This is an anonymous, judgment-free community. Be kind, respectful, and supportive.',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Recent Discussions Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Discussions',
                  style: AppTextStyles.heading3,
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.lavender.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Text('📈', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Discussions List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: discussions.length,
              itemBuilder: (context, index) {
                final discussion = discussions[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: DiscussionCard(
                    title: discussion['title'],
                    category: discussion['category'],
                    categoryColor: discussion['categoryColor'],
                    timeAgo: discussion['timeAgo'],
                    author: discussion['author'],
                    replies: discussion['replies'],
                    likes: discussion['likes'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DiscussionDetailScreen(
                            title: discussion['title'],
                            category: discussion['category'],
                            categoryColor: discussion['categoryColor'],
                            author: discussion['author'],
                            timeAgo: discussion['timeAgo'],
                            replies: discussion['replies'],
                            likes: discussion['likes'],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showCreatePostDialog(context);
        },
        backgroundColor: AppColors.lavender,
        child: const Icon(Icons.add, color: AppColors.white),
      ),
    );
  }

  void _showCreatePostDialog(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController contentController = TextEditingController();
    String selectedCategory = 'Mental Health';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create New Post'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: topics.map<DropdownMenuItem<String>>((topic) => DropdownMenuItem<String>(
                  value: topic['label'] as String,
                  child: Text(topic['label'] as String),
                )).toList(),
                onChanged: (value) {
                  selectedCategory = value!;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: contentController,
                decoration: const InputDecoration(
                  labelText: 'Share your thoughts...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Post created successfully!'),
                    backgroundColor: AppColors.success,
                  ),
                );
              }
            },
            child: const Text('Post'),
          ),
        ],
      ),
    );
  }
}