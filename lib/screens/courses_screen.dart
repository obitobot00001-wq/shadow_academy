import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme.dart';
import '../models/lesson.dart';
import 'lesson_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key, required this.prefs});
  final SharedPreferences prefs;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('مكتبة الدروس'), actions: [IconButton(onPressed: () => showSearch(context: context, delegate: _LessonSearch(prefs)), icon: const Icon(Icons.search))]),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('اختر مسارك وابدأ من المستوى المناسب.', style: TextStyle(color: Colors.white60)), const SizedBox(height: 16),
      for (final lesson in lessons) Card(child: ListTile(contentPadding: const EdgeInsets.all(14), leading: Container(width: 48, height: 48, alignment: Alignment.center, decoration: BoxDecoration(color: shadowCyan.withOpacity(.1), borderRadius: BorderRadius.circular(14)), child: Text(lesson.icon, style: const TextStyle(fontSize: 24))), title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text('${lesson.level} • ${lesson.description}', style: const TextStyle(fontSize: 12, color: Colors.white60))), trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonScreen(lesson: lesson, prefs: prefs))))),
    ]),
  );
}

class _LessonSearch extends SearchDelegate<String> {
  _LessonSearch(this.prefs);
  final SharedPreferences prefs;
  @override
  List<Widget> buildActions(BuildContext context) => [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];
  @override
  Widget buildLeading(BuildContext context) => IconButton(onPressed: () => close(context, ''), icon: const Icon(Icons.arrow_back));
  @override
  Widget buildResults(BuildContext context) => _results(context);
  @override
  Widget buildSuggestions(BuildContext context) => _results(context);
  Widget _results(BuildContext context) => ListView(children: [for (final l in lessons.where((e) => e.title.contains(query) || e.description.contains(query))) ListTile(title: Text(l.title), subtitle: Text(l.level), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LessonScreen(lesson: l, prefs: prefs))))]);
}
