import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme.dart';
import '../models/lesson.dart';
import 'ai_screen.dart';

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key, required this.lesson, required this.prefs});
  final Lesson lesson; final SharedPreferences prefs;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(lesson.title)),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: shadowPanel, borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(lesson.icon, style: const TextStyle(fontSize: 38)), const SizedBox(height: 12), Text(lesson.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), Text('المستوى: ${lesson.level}', style: const TextStyle(color: shadowCyan)), const SizedBox(height: 12), Text(lesson.description, style: const TextStyle(height: 1.6, color: Colors.white70))])),
      const SizedBox(height: 20), const Text('خطة الدرس', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const _StepTile(number: '01', title: 'افهم الفكرة', body: 'اطلب من المدرّس الذكي شرح المفهوم بأمثلة مناسبة لمستواك.'),
      const _StepTile(number: '02', title: 'جرّب بنفسك', body: 'حل التمرين قبل طلب الحل، واستخدم التلميح عند الحاجة.'),
      const _StepTile(number: '03', title: 'اختبر فهمك', body: 'اطلب اختباراً قصيراً ثم راجع أخطاءك.'),
      const SizedBox(height: 18), FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AiScreen(prefs: prefs, initialPrompt: lesson.topic))), icon: const Icon(Icons.auto_awesome), label: const Text('ابدأ الدرس مع المدرّس الذكي')),
      const SizedBox(height: 10), OutlinedButton.icon(onPressed: () async { await prefs.setInt('completed', (prefs.getInt('completed') ?? 0) + 1); if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم تسجيل إنجاز الدرس!'))); }, icon: const Icon(Icons.check_circle_outline), label: const Text('تسجيل الدرس كمكتمل')),
    ]),
  );
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.number, required this.title, required this.body});
  final String number, title, body;
  @override
  Widget build(BuildContext context) => ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: shadowCyan.withOpacity(.13), child: Text(number, style: const TextStyle(color: shadowCyan, fontWeight: FontWeight.bold))), title: Text(title), subtitle: Text(body, style: const TextStyle(color: Colors.white60, height: 1.5)));
}
