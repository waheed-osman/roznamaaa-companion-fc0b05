import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class EntertainmentScreen extends StatelessWidget {
  const EntertainmentScreen({super.key});

  final List<Map<String, dynamic>> items = const [
    {'title': 'دفتر الذكريات', 'subtitle': 'دوِّن أجمل لحظاتك اليومية', 'icon': Icons.book_rounded, 'action': 'دوِّن'},
    {'title': 'صور وبطاقات', 'subtitle': 'استكشف بطاقات التهنئة والتصاميم', 'icon': Icons.photo_library_rounded, 'action': 'استكشف'},
    {'title': 'حاسبة العمر', 'subtitle': 'احسب عمرك بدقة بالسنوات والأيام', 'icon': Icons.cake_rounded, 'action': 'احسب'},
    {'title': 'كرة القدم', 'subtitle': 'تابع المواعيد وأبرز النتائج', 'icon': Icons.sports_soccer_rounded, 'action': 'تابع'},
    {'title': 'قصص الأطفال', 'subtitle': 'اقرأ أجمل القصص الممتعة والتربوية', 'icon': Icons.auto_stories_rounded, 'action': 'اقرأ'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(AppTheme.pagePadding),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.celebration_rounded, color: AppTheme.onHero, size: 28),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الترفيه والعائلة', style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('لحظات جميلة لك ولعائلتك كل يوم', style: TextStyle(color: AppTheme.onHero, fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = items[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(item['icon'] as IconData, color: Theme.of(context).colorScheme.tertiary, size: 26),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                    const SizedBox(height: 4),
                                    Text(item['subtitle'] as String, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                                  ],
                                ),
                              ),
                              FilledButton.tonal(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('جارٍ فتح: ${item['title']}')),
                                  );
                                },
                                child: Text(item['action'] as String),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: items.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
