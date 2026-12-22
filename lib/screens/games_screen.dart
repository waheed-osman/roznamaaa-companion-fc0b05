import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  final List<Map<String, dynamic>> games = const [
    {'title': 'السمكري الذكي', 'desc': 'أصلح الأنابيب المتكسرة', 'icon': Icons.plumbing_rounded, 'color': Color(0xFF8B5CF6)},
    {'title': 'الكنز المفقود', 'desc': 'ابحث عن الذهب الخفي', 'icon': Icons.explore_rounded, 'color': Color(0xFFEC4899)},
    {'title': 'مختبر الألوان', 'desc': 'امزج الألوان باحتراف', 'icon': Icons.palette_rounded, 'color': Color(0xFF3B82F6)},
    {'title': 'الطريق الوحيد', 'desc': 'لغز المتاهة السريعة', 'icon': Icons.alt_route_rounded, 'color': Color(0xFF10B981)},
    {'title': 'كراج السيارات', 'desc': 'رتب السيارات بذكاء', 'icon': Icons.directions_car_rounded, 'color': Color(0xFFF59E0B)},
    {'title': 'شمس وقمر', 'desc': 'تحديات التوازن الكوني', 'icon': Icons.nightlight_rounded, 'color': Color(0xFF6366F1)},
    {'title': 'كلمات متقاطعة', 'desc': 'نشّط عقلك وذاكرتك', 'icon': Icons.grid_view_rounded, 'color': Color(0xFF14B8A6)},
    {'title': 'الصناديق المرحة', 'desc': 'اكتشف الجوائز المخفية', 'icon': Icons.card_giftcard_rounded, 'color': Color(0xFFEF4444)},
    {'title': 'الكهربائي الذكي', 'desc': 'وصل الأسلاك الصحيحة', 'icon': Icons.electric_bolt_rounded, 'color': Color(0xFFEAB308)},
    {'title': 'كلمة السر', 'desc': 'لعبة الذكاء الكلاسيكية', 'icon': Icons.vpn_key_rounded, 'color': Color(0xFF06B6D4)},
    {'title': 'نونوجرام', 'desc': 'الرسم بالأرقام والمنطق', 'icon': Icons.brush_rounded, 'color': Color(0xFF84CC16)},
    {'title': 'سودوكو', 'desc': 'الأرقام الممتعة كل يوم', 'icon': Icons.extension_rounded, 'color': Color(0xFFD946EF)},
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.sports_esports_rounded, color: AppTheme.onHero, size: 28),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('الألعاب الترفيهية', style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold)),
                              SizedBox(height: 4),
                              Text('العب، تحدَّ واستمتع بأوقات فراغك', style: TextStyle(color: AppTheme.onHero, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.pagePadding),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final game = games[index];
                    final color = game['color'] as Color;
                    return Card(
                      child: InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('جارٍ فتح لعبة: ${game['title']}...')),
                          );
                        },
                        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: color.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(game['icon'] as IconData, color: color, size: 24),
                                  ),
                                  const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    game['title'] as String,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    game['desc'] as String,
                                    style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 11),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: games.length,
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
