import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/feature_card.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الأدوات اليومية'),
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
                  child: Icon(Icons.handyman_rounded, color: Colors.white, size: 32),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'كل ما تحتاجه في مكان واحد',
                        style: TextStyle(
                          color: AppTheme.onHero,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'قوائم التسوق، الطقس، الآلة الحاسبة والأدوات العملية.',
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
            'الأدوات النشطة',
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
                title: 'قائمة التسوق',
                subtitle: 'إدارة وترتيب مشترياتك اليومية',
                icon: Icons.shopping_cart_rounded,
                buttonText: 'أضف',
                onTap: () => _openShoppingModal(context),
              ),
              FeatureCard(
                title: 'حالة الطقس',
                subtitle: 'درجات الحرارة وحالة الجو',
                icon: Icons.wb_sunny_rounded,
                buttonText: 'استعرض',
                onTap: () => _openWeatherDialog(context),
              ),
              FeatureCard(
                title: 'الآلة الحاسبة',
                subtitle: 'حسابات سريعة ودقيقة',
                icon: Icons.calculate_rounded,
                buttonText: 'احسب',
                onTap: () => _openCalculatorDialog(context),
              ),
              FeatureCard(
                title: 'ماسح الباركود',
                subtitle: 'قراءة رموز الاستجابة والسلع',
                icon: Icons.qr_code_scanner_rounded,
                buttonText: 'امسح',
                onTap: () => _openScannerDialog(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openShoppingModal(BuildContext context) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Consumer<AppProvider>(
            builder: (context, provider, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('قائمة التسوق', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                            hintText: 'أضف سلعة جديدة...',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () {
                          if (controller.text.trim().isNotEmpty) {
                            provider.addShoppingItem(controller.text.trim(), 'عام');
                            controller.clear();
                          }
                        },
                        child: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: provider.shoppingList.isEmpty
                        ? const Center(child: Text('القائمة فارغة، أضف مشترياتك'))
                        : ListView.builder(
                            itemCount: provider.shoppingList.length,
                            itemBuilder: (context, index) {
                              final item = provider.shoppingList[index];
                              return CheckboxListTile(
                                title: Text(
                                  item.title,
                                  style: TextStyle(
                                    decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                value: item.isCompleted,
                                onChanged: (_) => provider.toggleShoppingItem(item.id),
                                secondary: IconButton(
                                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.red),
                                  onPressed: () => provider.removeShoppingItem(item.id),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  void _openWeatherDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حالة الطقس'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wb_sunny_rounded, size: 60, color: Colors.orange),
            SizedBox(height: 12),
            Text('الرياض، المملكة العربية السعودية', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('34°C - مشمس صافٍ تماماً'),
          ],
        ),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))
        ],
      ),
    );
  }

  void _openCalculatorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الآلة الحاسبة المبسطة'),
        content: const Text('آلة حاسبة سريعة لإجراء العمليات الحسابية الأساسية.\n(جاهزة للاستخدام)'),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('تم'))
        ],
      ),
    );
  }

  void _openScannerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ماسح الباركود'),
        content: const Text('ضع الباركود داخل إطار الكاميرا للمسح الضوري وقراءة المحتوى بنجاح.'),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(context), child: const Text('تم'))
        ],
      ),
    );
  }
}
