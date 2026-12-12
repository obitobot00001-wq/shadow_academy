import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.prefs});
  final SharedPreferences prefs;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('الإعدادات والتحكم')), body: ListView(padding: const EdgeInsets.all(18), children: [
    Card(child: Column(children: [const ListTile(leading: Icon(Icons.tune, color: shadowCyan), title: Text('مركز التحكم', style: TextStyle(fontWeight: FontWeight.bold))), const Divider(height: 1), ListTile(leading: const Icon(Icons.auto_awesome), title: const Text('مزود الذكاء الاصطناعي'), subtitle: const Text('إدارة Gemini وDeepSeek ومفاتيح API'), onTap: () => _info(context, 'إعداد الذكاء الاصطناعي', 'افتح تبويب الذكاء الاصطناعي ثم اضغط أيقونة الإعدادات لإدخال المفتاح واختيار المزود.')), ListTile(leading: const Icon(Icons.school_outlined), title: const Text('المناهج والمستويات'), subtitle: const Text('الدروس والتمارين والاختبارات'), onTap: () => _info(context, 'المناهج', 'يمكنك فتح مكتبة الدروس واختيار أي مستوى. اطلب من المدرّس إنشاء مسار تعلّم جديد.')), ListTile(leading: const Icon(Icons.lock_outline), title: const Text('الخصوصية والأمان'), subtitle: const Text('مفتاح API لا يُحفظ بعد إغلاق الجلسة'), onTap: () => _info(context, 'الخصوصية', 'المفتاح يبقى في ذاكرة التطبيق خلال الجلسة. لا تضع مفتاحاً سرياً في نسخة منشورة للآخرين؛ استخدم خادماً وسيطاً آمناً.'))])),
    const SizedBox(height: 18), Card(child: ListTile(leading: const Icon(Icons.restart_alt, color: Colors.orangeAccent), title: const Text('إعادة ضبط التقدّم'), subtitle: const Text('يمسح عدد الدروس المكتملة فقط'), onTap: () async { await prefs.setInt('completed', 0); if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إعادة ضبط التقدّم.'))); })),
    const SizedBox(height: 18), const Center(child: Text('SHADOW ACADEMY • FLUTTER EDITION', style: TextStyle(color: shadowCyan, fontSize: 11, letterSpacing: 1.1))),
  ]));
  void _info(BuildContext context, String title, String body) => showDialog(context: context, builder: (_) => AlertDialog(title: Text(title), content: Text(body), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إغلاق'))]));
}
