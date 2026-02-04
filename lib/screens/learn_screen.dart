import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/category_chip.dart';
import '../widgets/article_card.dart';
import 'article_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? selectedCategory;

  final List<Map<String, dynamic>> categories = [
    {'id': 'womens-health', 'label': "Women's Health", 'color': AppColors.softPink},
    {'id': 'mental-wellbeing', 'label': 'Mental Well-being', 'color': AppColors.lavender},
  ];

  final Map<String, dynamic> featuredArticle = {
    'title': 'Complete Guide to Hormonal Health',
    'description': 'Understand how hormones affect your body and learn strategies for balance...',
    'category': "Women's Health",
    'categoryColor': AppColors.softPink,
    'readTime': 12,
    'featured': true,
  };

  final List<Map<String, dynamic>> recentArticles = [
    {
      'title': 'Understanding Your Menstrual Cycle',
      'category': "Women's Health",
      'categoryColor': AppColors.softPink,
      'readTime': 5,
      'description': 'Learn about the four phases of your cycle and how to work with your...',
    },
    {
      'title': 'Managing Stress in the Workplace',
      'category': 'Mental Well-being',
      'categoryColor': AppColors.lavender,
      'readTime': 7,
      'description': 'Practical strategies for maintaining mental health at work.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Learn & Grow'),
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
                hintText: 'Search articles, topics...',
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
          
          // Categories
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
                  'Categories',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: AppSpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((category) => Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: CategoryChip(
                        label: category['label'],
                        color: category['color'],
                        isSelected: selectedCategory == category['id'],
                        onTap: () {
                          setState(() {
                            selectedCategory = selectedCategory == category['id'] 
                                ? null 
                                : category['id'];
                          });
                        },
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Featured Article
                  const Text(
                    'Featured Article',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  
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
                                  color: featuredArticle['categoryColor'].withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                                ),
                                child: Text(
                                  featuredArticle['category'],
                                  style: AppTextStyles.caption.copyWith(
                                    color: featuredArticle['categoryColor'],
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.lavender.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                                ),
                                child: Text(
                                  'Featured',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.lavender,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: AppSpacing.md),
                          
                          Text(
                            featuredArticle['title'],
                            style: AppTextStyles.heading2.copyWith(fontSize: 20),
                          ),
                          
                          const SizedBox(height: AppSpacing.sm),
                          
                          Text(
                            featuredArticle['description'],
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                          
                          const SizedBox(height: AppSpacing.lg),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${featuredArticle['readTime']} min read',
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ArticleDetailScreen(
                                        title: featuredArticle['title'],
                                        category: featuredArticle['category'],
                                        categoryColor: featuredArticle['categoryColor'],
                                        readTime: featuredArticle['readTime'],
                                        content: 'Understanding hormonal health is crucial for women\'s overall wellbeing. Hormones play a vital role in regulating various bodily functions including metabolism, mood, reproductive health, and energy levels.\n\nThe endocrine system produces hormones that act as chemical messengers, coordinating activities throughout your body. Key hormones for women include estrogen, progesterone, testosterone, cortisol, insulin, and thyroid hormones.\n\nEstrogen and progesterone fluctuate throughout your menstrual cycle, affecting not just reproduction but also bone health, cardiovascular function, and brain chemistry. Understanding these patterns can help you optimize your health and manage symptoms.\n\nFactors that can disrupt hormonal balance include stress, poor sleep, inadequate nutrition, lack of exercise, and environmental toxins. By addressing these lifestyle factors, you can support your body\'s natural hormone production and regulation.\n\nSigns of hormonal imbalance may include irregular periods, mood swings, fatigue, weight changes, sleep disturbances, and skin issues. If you experience persistent symptoms, consult with a healthcare provider for proper evaluation and treatment options.',
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.softPink,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.lg,
                                    vertical: AppSpacing.sm,
                                  ),
                                ),
                                child: const Text('Read Now'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Recent Articles
                  const Text(
                    'Recent Articles',
                    style: AppTextStyles.heading3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  
                  ...recentArticles.map((article) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: ArticleCard(
                      title: article['title'],
                      category: article['category'],
                      categoryColor: article['categoryColor'],
                      readTime: article['readTime'],
                      description: article['description'],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ArticleDetailScreen(
                              title: article['title'],
                              category: article['category'],
                              categoryColor: article['categoryColor'],
                              readTime: article['readTime'],
                              content: _getArticleContent(article['title']),
                            ),
                          ),
                        );
                      },
                    ),
                  )).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getArticleContent(String title) {
    switch (title) {
      case 'Understanding Your Menstrual Cycle':
        return 'Your menstrual cycle is a complex process that involves four distinct phases, each with unique characteristics and hormonal changes.\n\nMenstrual Phase (Days 1-5): This is when menstruation occurs. Hormone levels are at their lowest, and you may experience fatigue and cramping.\n\nFollicular Phase (Days 1-13): Overlapping with menstruation, this phase involves the development of follicles in your ovaries. Energy levels typically increase during this time.\n\nOvulation (Around Day 14): The release of an egg from the ovary. You may notice increased energy, clearer skin, and heightened mood.\n\nLuteal Phase (Days 15-28): After ovulation, progesterone rises. You might experience PMS symptoms like mood changes, bloating, and food cravings.\n\nUnderstanding these phases can help you plan activities, manage symptoms, and optimize your health throughout the month.';
      case 'Managing Stress in the Workplace':
        return 'Workplace stress is a common challenge that can significantly impact your mental and physical health. Here are evidence-based strategies to help you manage stress effectively.\n\nIdentify Stress Triggers: Keep a stress diary to identify patterns and specific situations that cause stress.\n\nTime Management: Prioritize tasks, set realistic deadlines, and break large projects into smaller, manageable steps.\n\nBoundary Setting: Learn to say no to excessive demands and establish clear work-life boundaries.\n\nMindfulness Practices: Incorporate brief meditation or breathing exercises into your workday.\n\nPhysical Activity: Take regular breaks to move your body, even if it\'s just a short walk.\n\nSocial Support: Build positive relationships with colleagues and don\'t hesitate to seek help when needed.\n\nRemember, managing workplace stress is an ongoing process that requires consistent effort and self-compassion.';
      default:
        return 'This is a comprehensive article about wellness and health. The content provides valuable insights and practical tips for improving your overall wellbeing.';
    }
  }
}