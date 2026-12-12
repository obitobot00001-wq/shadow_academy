import 'package:flutter/material.dart';
import '../core/theme.dart';

class LabScreen extends StatelessWidget {
  const LabScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('المختبر الدفاعي')), body: ListView(padding: const EdgeInsets.all(18), children: [
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: shadowPanel, borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.shield_moon_outlined, color: shadowCyan, size: 32), SizedBox(height: 10), Text('تعلّم بالممارسة — بأمان', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('كل التجارب هنا تعليمية ومحلية أو مبنية على بيانات وهمية. لا تستهدف أجهزة أو مواقع حقيقية.', style: TextStyle(color: Colors.white60, height: 1.6))])),
    const SizedBox(height: 18),
    _LabItem(icon: Icons.fact_check_outlined, title: 'فحص قوة كلمة مرور تجريبية', description: 'تعرّف على مبادئ كلمات المرور دون إرسالها لأي خدمة.'),
    _LabItem(icon: Icons.article_outlined, title: 'تحليل سجلات وهمية', description: 'تعرّف على محاولات الدخول غير المعتادة من سجل تدريبي.'),
    _LabItem(icon: Icons.code_rounded, title: 'مراجعة كود آمن', description: 'تعلّم التحقق من المدخلات ومعالجة الأخطاء.'),
    _LabItem(icon: Icons.flag_outlined, title: 'تحديات CTF للمبتدئين', description: 'ألغاز تعليمية داخل بيئة افتراضية لا تتصل بأهداف خارجية.'),
  ]));
}

class _LabItem extends StatelessWidget {
  const _LabItem({required this.icon, required this.title, required this.description});
  final IconData icon; final String title, description;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(contentPadding: const EdgeInsets.all(15), leading: Icon(icon, color: shadowPurple, size: 27), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(description, style: const TextStyle(color: Colors.white60, height: 1.4))), onTap: () => showDialog(context: context, builder: (_) => AlertDialog(title: Text(title), content: Text('$description\n\nيمكن للمدرّس الذكي إنشاء تمرين تدريبي لهذا الموضوع.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))]))));
}
