import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  final List<Map<String, dynamic>> healthTools = const [
    {'title': 'حاسبة الحمل', 'subtitle': 'تتبع مراحل الحمل والولادة', 'icon': Icons.child_friendly_rounded, 'action': 'احسبي'},
    {'title': 'حاسبة الدورة الشهرية', 'subtitle': 'متابعة التبويض والخصوبة', 'icon': Icons.event_repeat_rounded, 'action': 'احسبي'},
    {'title': 'منبه الدواء', 'subtitle': 'مواعيد الأدوية بدقة تامة', 'icon': Icons.medication_rounded, 'action': 'اضبط'},
    {'title': 'فيديوهات طبية', 'subtitle': 'نصائح وإرشادات صحية موثوقة', 'icon': Icons.video_library_rounded, 'action': 'شاهد'},
    {'title': 'السعرات الحرارية', 'subtitle': 'احسب السعرات في وجباتك اليومية', 'icon': Icons.local_fire_department_rounded, 'action': 'احسب'},
    {'title': 'حاسبة كتلة الجسم', 'subtitle': 'مؤشر الوزن المثالي BMI', 'icon': Icons.monitor_weight_rounded, 'action': 'احسب'},
    {'title': 'موسوعة الدواء', 'subtitle': 'دليل الأدوية والاستخدامات', 'icon': Icons.menu_book_rounded, 'action': 'ابحث'},
    {'title': 'الإسعافات الأولية', 'subtitle': 'دليلك للتعامل مع الحالات الطارئة', 'icon': Icons.health_and_safety_rounded, 'action': 'تعلَّم'},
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
                      child: const Icon(Icons.favorite_rounded, color: AppTheme.onHero, size: 28),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الصحة والعافية', style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('صحتك تبدأ بخطوة واعية نحو حياة أفضل', style: TextStyle(color: AppTheme.onHero, fontSize: 13)),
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
                    final item = healthTools[index];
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
                                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(item['icon'] as IconData, color: Theme.of(context).colorScheme.primary, size: 26),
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
                                    SnackBar(content: Text('جارٍ تشغيل: ${item['title']}')),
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
                  childCount: healthTools.length,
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
