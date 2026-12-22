import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  final List<Map<String, String>> prayerTimesList = const [
    {'name': 'الفجر', 'time': '04:45 ص'},
    {'name': 'الشروق', 'time': '06:15 ص'},
    {'name': 'الظهر', 'time': '12:05 م'},
    {'name': 'العصر', 'time': '03:25 م'},
    {'name': 'المغرب', 'time': '05:50 م'},
    {'name': 'العشاء', 'time': '07:10 م'},
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Top Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.pagePadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: primaryColor.withValues(alpha: 0.15),
                          child: Icon(Icons.person_rounded, color: primaryColor),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('مرحباً بك', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text('العائلة المباركة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_rounded),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('لا توجد إشعارات جديدة')),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.settings_rounded),
                          onPressed: () {
                            provider.toggleTheme();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(provider.isDarkMode ? 'تم تفعيل الوضع الليلي' : 'تم تفعيل الوضع النهاري')),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Hero Banner (الروزنامة الكبرى)
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.location_on_rounded, color: AppTheme.onHero, size: 18),
                            SizedBox(width: 4),
                            Text('المنيل، القاهرة', style: TextStyle(color: AppTheme.onHero, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('الثلاثاء', style: TextStyle(color: AppTheme.onHero, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('١٢ رجب ١٤٤٨ هـ', style: TextStyle(color: AppTheme.onHero, fontSize: 24, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    const Text('22 ديسمبر 2026 م', style: TextStyle(color: AppTheme.onHero, fontSize: 14)),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('المتبقي لأذان الفجر:', style: TextStyle(color: AppTheme.onHero, fontSize: 13)),
                          Text('04 س 12 د', style: TextStyle(color: AppTheme.onHero, fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Prayer Times Horizontal
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.pagePadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('أوقات الصلاة اليوم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 85,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: prayerTimesList.length,
                        itemBuilder: (context, index) {
                          final item = prayerTimesList[index];
                          final isCurrent = index == 2; // الظهر كمثال
                          return Container(
                            width: 90,
                            margin: const EdgeInsets.only(left: 10),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isCurrent ? primaryColor : Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                              border: Border.all(
                                color: isCurrent ? Colors.transparent : Colors.grey.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item['name']!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isCurrent ? Colors.white : null,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item['time']!,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isCurrent ? Colors.white70 : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Prayer Tracker Section (مسجل العبادات)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('مسجل العبادات اليومية', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('هل صليت الفرائض اليوم؟', style: TextStyle(fontSize: 13, color: Colors.grey)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final prayer = provider.prayers[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(prayer.prayerName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [
                                FilterChip(
                                  label: const Text('في المسجد'),
                                  selected: prayer.inMosque,
                                  onSelected: (val) => provider.updatePrayer(index, inMosque: val),
                                ),
                                FilterChip(
                                  label: const Text('جماعة'),
                                  selected: prayer.jamaah,
                                  onSelected: (val) => provider.updatePrayer(index, jamaah: val),
                                ),
                                FilterChip(
                                  label: const Text('على وقتها'),
                                  selected: prayer.onTime,
                                  onSelected: (val) => provider.updatePrayer(index, onTime: val),
                                ),
                                FilterChip(
                                  label: const Text('قضاء'),
                                  selected: prayer.qada,
                                  onSelected: (val) => provider.updatePrayer(index, qada: val),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: provider.prayers.length,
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
