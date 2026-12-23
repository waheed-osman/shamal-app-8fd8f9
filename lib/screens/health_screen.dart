import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../widgets/feature_card.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصحة والعافية'),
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
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.favorite_rounded, color: Colors.white, size: 32),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'صحتك تبدأ بخطوة',
                        style: TextStyle(
                          color: AppTheme.onHero,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'حاسبات صحية، تتبع الأدوية والإرشادات اليومية.',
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
            'أدوات الصحة',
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
                title: 'حاسبة كتلة الجسم',
                subtitle: 'احسب مؤشر الوزن المثالي BMI',
                icon: Icons.monitor_weight_rounded,
                buttonText: 'احسب',
                onTap: () => _showBmiDialog(context),
              ),
              FeatureCard(
                title: 'السعرات الحرارية',
                subtitle: 'معرفة السعرات للأطعمة اليومية',
                icon: Icons.local_fire_department_rounded,
                buttonText: 'استعرض',
                onTap: () => _showInfoDialog(context, 'السعرات الحرارية', 'تحتاج الأجسام البالغة إلى ما بين 2000 إلى 2500 سعرة حرارية يومياً حسب النشاط.'),
              ),
              FeatureCard(
                title: 'حاسبة الحمل',
                subtitle: 'تابعي مراحل الحمل أسبوع بأسبوع',
                icon: Icons.child_friendly_rounded,
                buttonText: 'احسبي',
                onTap: () => _showInfoDialog(context, 'حاسبة الحمل', 'أدوات دقيقة لتقدير موعد الولادة وتطور الجنين.'),
              ),
              FeatureCard(
                title: 'منبه الدواء',
                subtitle: 'تذكير بمواعيد الأدوية والفيتامينات',
                icon: Icons.medication_rounded,
                buttonText: 'اضبط',
                onTap: () => _showInfoDialog(context, 'منبه الدواء', 'لا تفوت أي جرعة دواء مع التنبيهات الذكية اليومية.'),
              ),
              FeatureCard(
                title: 'الإسعافات الأولية',
                subtitle: 'إرشادات عاجلة للطوارئ والحوادث',
                icon: Icons.medical_services_rounded,
                buttonText: 'تعلم',
                onTap: () => _showInfoDialog(context, 'الإسعافات الأولية', 'تعلم خطوات التعامل مع حالات الاختناق، الجروح، والكسور البسيطة.'),
              ),
              FeatureCard(
                title: 'موسوعة الأدوية',
                subtitle: 'معلومات الاستخدام والتحذيرات',
                icon: Icons.local_pharmacy_rounded,
                buttonText: 'ابحث',
                onTap: () => _showInfoDialog(context, 'موسوعة الأدوية', 'قاعدة بيانات مبسطة لتعريفات الأدوية والأعراض الجانبية.'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showBmiDialog(BuildContext context) {
    final weightController = TextEditingController();
    final heightController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حاسبة كتلة الجسم BMI'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'الوزن (كجم)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'الطول (سم)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final w = double.tryParse(weightController.text) ?? 0;
              final h = double.tryParse(heightController.text) ?? 0;
              if (w > 0 && h > 0) {
                final heightM = h / 100;
                final bmi = w / (heightM * heightM);
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('نتيجة الفحص'),
                    content: Text('مؤشر كتلة الجسم الخاص بك هو: ${bmi.toStringAsFixed(1)}\n(${_getBmiCategory(bmi)})'),
                    actions: [
                      FilledButton(onPressed: () => Navigator.pop(context), child: const Text('تم'))
                    ],
                  ),
                );
              }
            },
            child: const Text('احسب'),
          ),
        ],
      ),
    );
  }

  String _getBmiCategory(double bmi) {
    if (bmi < 18.5) return 'وزن منخفض';
    if (bmi < 25) return 'وزن مثالي وطبيعي';
    if (bmi < 30) return 'زيادة في الوزن';
    return 'سمنة مفرطة';
  }

  void _showInfoDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content, style: const TextStyle(height: 1.5)),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))
        ],
      ),
    );
  }
}
