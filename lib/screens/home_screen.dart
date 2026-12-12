import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme.dart';
import '../models/lesson.dart';
import 'ai_screen.dart';
import 'courses_screen.dart';
import 'lab_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.prefs});
  final SharedPreferences prefs;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  int get completed => widget.prefs.getInt('completed') ?? 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      _Dashboard(prefs: widget.prefs, onGo: (v) => setState(() => tab = v)),
      CoursesScreen(prefs: widget.prefs),
      AiScreen(prefs: widget.prefs),
      const LabScreen(),
      SettingsScreen(prefs: widget.prefs),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'الدروس'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'الذكاء'),
          NavigationDestination(icon: Icon(Icons.security_rounded), label: 'المختبر'),
          NavigationDestination(icon: Icon(Icons.tune_rounded), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard({required this.prefs, required this.onGo});
  final SharedPreferences prefs;
  final ValueChanged<int> onGo;
  @override
  Widget build(BuildContext context) {
    final done = prefs.getInt('completed') ?? 0;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 28), children: [
      Row(children: [
        Container(width: 46, height: 46, decoration: BoxDecoration(gradient: const LinearGradient(colors: [shadowCyan, shadowPurple]), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.bolt, color: shadowBg, size: 28)),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SHADOW', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2)), Text('ACADEMY  /  LEARN • BUILD • DEFEND', style: TextStyle(fontSize: 9, color: shadowCyan, letterSpacing: 1.1))])),
        const Icon(Icons.notifications_none_rounded, color: Colors.white70),
      ]),
      const SizedBox(height: 26),
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF172A42), Color(0xFF17152E)]), border: Border.all(color: shadowCyan.withOpacity(.28))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('مرحباً بك في الأكاديمية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), const Text('تعلّم البرمجة، اختبر مستواك، واطلب المساعدة من مدرّسك الذكي.', style: TextStyle(color: Color(0xFFB7C5D9), height: 1.6)),
        const SizedBox(height: 18), Row(children: [Expanded(child: FilledButton.icon(onPressed: () => onGo(1), icon: const Icon(Icons.play_arrow_rounded), label: const Text('ابدأ التعلّم'))), const SizedBox(width: 10), OutlinedButton.icon(onPressed: () => onGo(2), icon: const Icon(Icons.auto_awesome), label: const Text('اسأل AI'))]),
      ])),
      const SizedBox(height: 20),
      Row(children: [Expanded(child: _StatCard(icon: Icons.school_outlined, label: 'الدروس', value: '${lessons.length}')), const SizedBox(width: 10), Expanded(child: _StatCard(icon: Icons.check_circle_outline, label: 'المكتمل', value: '$done')), const SizedBox(width: 10), const Expanded(child: _StatCard(icon: Icons.local_fire_department_outlined, label: 'المستوى', value: '1'))]),
      const SizedBox(height: 26),
      const Text('مسارات التعلّم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      _PathCard(icon: Icons.code_rounded, title: 'تطوير البرمجيات', sub: 'Python • المنطق • بناء المشاريع', color: shadowCyan, onTap: () => onGo(1)),
      _PathCard(icon: Icons.shield_outlined, title: 'الأمن السيبراني الدفاعي', sub: 'حماية التطبيقات • تحليل السجلات • CTF آمن', color: shadowPurple, onTap: () => onGo(3)),
      _PathCard(icon: Icons.psychology_alt_outlined, title: 'المدرّس الذكي', sub: 'أسئلة • تمارين • تصحيح • شرح الحلول', color: const Color(0xFFFFC66D), onTap: () => onGo(2)),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.icon, required this.label, required this.value});
  final IconData icon; final String label, value;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10), child: Column(children: [Icon(icon, color: shadowCyan), const SizedBox(height: 8), Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19)), Text(label, style: const TextStyle(fontSize: 11, color: Colors.white60))])));
}

class _PathCard extends StatelessWidget {
  const _PathCard({required this.icon, required this.title, required this.sub, required this.color, required this.onTap});
  final IconData icon; final String title, sub; final Color color; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(onTap: onTap, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7), leading: Container(width: 44, height: 44, decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(sub, style: const TextStyle(fontSize: 11, color: Colors.white54)), trailing: const Icon(Icons.chevron_right_rounded)));
}
