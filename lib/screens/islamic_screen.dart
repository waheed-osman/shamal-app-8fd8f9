import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/feature_card.dart';

class IslamicScreen extends StatelessWidget {
  const IslamicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإسلاميات والعبادات'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.mosque_rounded, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'إيمان يرافق يومك',
                        style: TextStyle(
                          color: AppTheme.onHero,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'المدينة الحالية: ${provider.selectedCity} • مواقيت دقيقة ومسبحة إلكترونية',
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'أبرز الأدوات الإسلامية',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.82,
            children: [
              FeatureCard(
                title: 'المسبحة الإلكترونية',
                subtitle: 'عدد التسبيحات: ${provider.tasbihCount}',
                icon: Icons.fingerprint_rounded,
                buttonText: 'سبّح',
                onTap: () => _openTasbihSheet(context),
              ),
              FeatureCard(
                title: 'مواقيت الصلاة',
                subtitle: 'أوقات الصلوات لمدينة ${provider.selectedCity}',
                icon: Icons.access_time_filled_rounded,
                buttonText: 'عرض',
                onTap: () => _openPrayerTimes(context),
              ),
              FeatureCard(
                title: 'القرآن الكريم',
                subtitle: 'تلاوة، سور وآيات مباركة',
                icon: Icons.menu_book_rounded,
                buttonText: 'اقرأ',
                onTap: () => _openQuranDialog(context),
              ),
              FeatureCard(
                title: 'الأحصنة والأذكار',
                subtitle: 'أذكار الصباح والمساء حصن المسلم',
                icon: Icons.shield_rounded,
                buttonText: 'استعراض',
                onTap: () => _openAdhkarDialog(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openTasbihSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Consumer<AppProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('المسبحة الإلكترونية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                      border: Border.all(color: Theme.of(context).colorScheme.primary, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        '${provider.tasbihCount}',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: provider.resetTasbih,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('إعادة'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red),
                      ),
                      const SizedBox(width: 16),
                      FilledButton.icon(
                        onPressed: provider.incrementTasbih,
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('سبحان الله'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _openPrayerTimes(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('مواقيت الصلاة - ${provider.selectedCity}'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: Icon(Icons.wb_sunny_outlined), title: Text('الفجر'), trailing: Text('04:45 ص')),
            ListTile(leading: Icon(Icons.wb_sunny), title: Text('الشروق'), trailing: Text('06:10 ص')),
            ListTile(leading: Icon(Icons.wb_sunny_rounded), title: Text('الظهر'), trailing: Text('12:15 م')),
            ListTile(leading: Icon(Icons.cloud_rounded), title: Text('العصر'), titleAlignment: ListTileTitleAlignment.center, trailing: Text('03:40 م')),
            ListTile(leading: Icon(Icons.nights_stay_outlined), title: Text('المغرب'), trailing: Text('06:25 م')),
            ListTile(leading: Icon(Icons.nightlight_round), title: Text('العشاء'), trailing: Text('07:55 م')),
          ],
        ),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('إغلاق'))
        ],
      ),
    );
  }

  void _openQuranDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('القرآن الكريم'),
        content: const Text('سورة الفاتحة\nبِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ (1) الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ (2) الرَّحْمَٰنِ الرَّحِيمِ (3) مَالِكِ يَوْمِ الدِّينِ (4)', style: TextStyle(height: 1.6)),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('تم'))
        ],
      ),
    );
  }

  void _openAdhkarDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('أذكار الصباح'),
        content: const Text('أصبحنا وأصبح الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له..', style: TextStyle(height: 1.5)),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('تم'))
        ],
      ),
    );
  }
}
