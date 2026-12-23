import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/feature_card.dart';

class CultureScreen extends StatelessWidget {
  const CultureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الثقافة والمعرفة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لا توجد إشعارات جديدة')),
              );
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        children: [
          // Hero header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.menu_book_rounded, color: Colors.white, size: 32),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'معرفة ثري يومك',
                        style: TextStyle(
                          color: AppTheme.onHero,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'استكشف الموسوعات، القصص والأمثال الشعبية والتاريخية.',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'الأقسام الثقافية',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
            children: [
              FeatureCard(
                title: 'حدث في مثل هذا اليوم',
                subtitle: 'أهم المناسبات والأحداث التاريخية',
                icon: Icons.event_note_rounded,
                buttonText: 'استعرض',
                onTap: () => _showDetail(context, 'حدث في مثل هذا اليوم', 'في مثل هذا اليوم من التاريخ، وقعت العديد من الأحداث العظيمة والاكتشافات العلمية التي غيرت مسار البشرية.'),
              ),
              FeatureCard(
                title: 'موسوعة الشعر',
                subtitle: 'أجمل القصائد والأبيات العربية',
                icon: Icons.rate_review_rounded,
                buttonText: 'اقرأ',
                onTap: () => _showDetail(context, 'موسوعة الشعر', 'قمة البلاغة والفصاحة من دواوين شعراء العرب القدامى والمحدثين.'),
              ),
              FeatureCard(
                title: 'الموسوعة الثقافية',
                subtitle: 'معلومات عامة وغزيرة',
                icon: Icons.lightbulb_rounded,
                buttonText: 'استكشف',
                onTap: () => _showDetail(context, 'الموسوعة الثقافية', 'معلومات من شتى العلوم والآداب لتغذية عقلك وفكرك اليومي.'),
              ),
              FeatureCard(
                title: 'تفسير الأحلام',
                subtitle: 'رموز ومعاني الرؤى',
                icon: Icons.nights_stay_rounded,
                buttonText: 'اكتشف',
                onTap: () => _showDetail(context, 'تفسير الأحلام', 'دليلك الموثوق لفهم دلالات الرموز في المنام حسب التراث.'),
              ),
              FeatureCard(
                title: 'معاني الأسماء',
                subtitle: 'معنى اسمك وأصوله',
                icon: Icons.badge_rounded,
                buttonText: 'ابحث',
                onTap: () => _showDetail(context, 'معاني الأسماء', 'اكتشف دلالات الأسماء العربية والعالمية وصفات حامليها.'),
              ),
              FeatureCard(
                title: 'موسوعة الطبخ',
                subtitle: 'أشهى الوصفات العربية والعالمية',
                icon: Icons.restaurant_rounded,
                buttonText: 'استكشف',
                onTap: () => _showDetail(context, 'موسوعة الطبخ', 'أطِباق شهية ومكونات سهلة لتحضير وجباتك اليومية.'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showDetail(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(content, style: const TextStyle(fontSize: 15, height: 1.6)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('حسناً'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
