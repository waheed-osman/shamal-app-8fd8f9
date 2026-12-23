import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات والمدن'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        children: [
          const Text(
            'تفضيلات المدينة لمواقيت الصلاة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('المدينة المفضلة:', style: TextStyle(fontSize: 16)),
                  DropdownButton<String>(
                    value: provider.selectedCity,
                    items: const [
                      DropdownMenuItem(value: 'الرياض', child: Text('الرياض')),
                      DropdownMenuItem(value: 'مكة المكرمة', child: Text('مكة المكرمة')),
                      DropdownMenuItem(value: 'المدينة المنورة', child: Text('المدينة المنورة')),
                      DropdownMenuItem(value: 'جدة', child: Text('جدة')),
                      DropdownMenuItem(value: 'الدمام', child: Text('الدمام')),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        provider.setCity(val);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'حول التطبيق',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.cardRadius)),
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: AppTheme.primaryColor),
                  title: Text('إصدار التطبيق'),
                  subtitle: Text('1.0.0 النسخة الشاملة'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.verified_rounded, color: AppTheme.secondaryColor),
                  title: Text('حالة الخدمات'),
                  subtitle: Text('جميع الخدمات تعمل بكفاءة عالية'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
