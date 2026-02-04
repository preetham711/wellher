import 'package:flutter/material.dart';
import '../constants/colors.dart';

class DiscussionDetailScreen extends StatefulWidget {
  final String title;
  final String category;
  final Color categoryColor;
  final String author;
  final String timeAgo;
  final int replies;
  final int likes;

  const DiscussionDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.categoryColor,
    required this.author,
    required this.timeAgo,
    required this.replies,
    required this.likes,
  });

  @override
  State<DiscussionDetailScreen> createState() => _DiscussionDetailScreenState();
}

class _DiscussionDetailScreenState extends State<DiscussionDetailScreen> {
  final TextEditingController _replyController = TextEditingController();
  bool isLiked = false;

  final List<Map<String, dynamic>> replies = [
    {
      'author': 'Sarah M.',
      'timeAgo': '1h ago',
      'content': 'I completely understand what you\'re going through. Setting boundaries has been key for me.',
      'likes': 12,
    },
    {
      'author': 'Anonymous',
      'timeAgo': '45m ago',
      'content': 'Have you tried time-blocking? It really helped me manage my schedule better.',
      'likes': 8,
    },
    {
      'author': 'Jessica K.',
      'timeAgo': '30m ago',
      'content': 'Self-care isn\'t selfish! Make sure you\'re taking time for yourself too.',
      'likes': 15,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          widget.category,
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Report functionality
            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Original Post
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: widget.categoryColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                                ),
                                child: Text(
                                  widget.category,
                                  style: AppTextStyles.caption.copyWith(
                                    color: widget.categoryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                widget.timeAgo,
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.textLight,
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: AppSpacing.sm),
                          
                          Text(
                            widget.title,
                            style: AppTextStyles.heading2.copyWith(fontSize: 20),
                          ),
                          
                          const SizedBox(height: AppSpacing.sm),
                          
                          Text(
                            'by ${widget.author}',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          
                          const SizedBox(height: AppSpacing.md),
                          
                          Text(
                            _getPostContent(widget.title),
                            style: AppTextStyles.body.copyWith(
                              height: 1.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          
                          const SizedBox(height: AppSpacing.lg),
                          
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isLiked = !isLiked;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Icon(
                                      isLiked ? Icons.favorite : Icons.favorite_outline,
                                      size: 20,
                                      color: isLiked ? AppColors.softPink : AppColors.textSecondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${widget.likes + (isLiked ? 1 : 0)}',
                                      style: AppTextStyles.bodySmall.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.lg),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.chat_bubble_outline,
                                    size: 20,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${replies.length}',
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.lg),
                  
                  // Replies Section
                  Text(
                    'Replies (${replies.length})',
                    style: AppTextStyles.heading3,
                  ),
                  
                  const SizedBox(height: AppSpacing.md),
                  
                  ...replies.map((reply) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  reply['author'],
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  reply['timeAgo'],
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textLight,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              reply['content'],
                              style: AppTextStyles.bodySmall.copyWith(
                                height: 1.4,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Row(
                              children: [
                                const Icon(
                                  Icons.favorite_outline,
                                  size: 16,
                                  color: AppColors.textSecondary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${reply['likes']}',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  )).toList(),
                ],
              ),
            ),
          ),
          
          // Reply Input
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: const BoxDecoration(
              color: AppColors.white,
              border: Border(
                top: BorderSide(color: AppColors.border, width: 1),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _replyController,
                      decoration: InputDecoration(
                        hintText: 'Write a supportive reply...',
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
                      maxLines: null,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                    ),
                    child: IconButton(
                      onPressed: () {
                        if (_replyController.text.isNotEmpty) {
                          // Add reply functionality
                          _replyController.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Reply posted successfully!'),
                              backgroundColor: AppColors.success,
                            ),
                          );
                        }
                      },
                      icon: const Icon(
                        Icons.send,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getPostContent(String title) {
    switch (title) {
      case 'Managing work-life balance as a new mom':
        return 'I recently became a mom and I\'m struggling to find the right balance between work responsibilities and taking care of my baby. I feel overwhelmed most days and guilty when I\'m at work thinking about my baby, and then guilty when I\'m with my baby thinking about work tasks.\n\nHow do other working moms manage this? Any tips for setting boundaries and managing the guilt? I want to be present for my child but also maintain my career.';
      case 'Anyone else struggling with anxiety lately?':
        return 'I\'ve been dealing with increased anxiety over the past few months. It seems to get worse in the evenings and affects my sleep. I\'ve tried some breathing exercises but I\'m looking for other strategies that have worked for people.\n\nIs this something others are experiencing too? What has helped you cope with anxiety in a healthy way?';
      case 'Best self-care practices that helped you':
        return 'I\'m trying to build better self-care habits but I\'m not sure where to start. I often feel guilty taking time for myself, especially with a busy schedule.\n\nWhat are some self-care practices that have made a real difference in your life? I\'m looking for both small daily habits and bigger weekly or monthly practices. Would love to hear what works for different people!';
      default:
        return 'This is a discussion post where community members share their experiences and support each other.';
    }
  }

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }
}