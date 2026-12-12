import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme.dart';
import '../services/ai_service.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key, required this.prefs, this.initialPrompt});
  final SharedPreferences prefs;
  final String? initialPrompt;
  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final input = TextEditingController();
  final scroll = ScrollController();
  final List<Map<String, String>> history = [];
  String apiKey = '';
  AiProvider provider = AiProvider.gemini;
  bool loading = false;
  bool seeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!seeded && widget.initialPrompt != null) {
      seeded = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _sendText(widget.initialPrompt!));
    }
  }

  @override
  void dispose() { input.dispose(); scroll.dispose(); super.dispose(); }

  Future<void> _configure() async {
    final keyController = TextEditingController(text: apiKey);
    var selected = provider;
    await showModalBottomSheet<void>(context: context, isScrollControlled: true, backgroundColor: shadowPanel, builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) => Padding(
      padding: EdgeInsets.fromLTRB(20, 22, 20, MediaQuery.of(ctx).viewInsets.bottom + 22),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('إعداد المدرّس الذكي', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), const SizedBox(height: 14),
        const Text('مزود الذكاء الاصطناعي'), const SizedBox(height: 8),
        SegmentedButton<AiProvider>(segments: const [ButtonSegment(value: AiProvider.gemini, label: Text('Gemini')), ButtonSegment(value: AiProvider.deepseek, label: Text('DeepSeek'))], selected: {selected}, onSelectionChanged: (v) => setSheet(() => selected = v.first)),
        const SizedBox(height: 14), TextField(controller: keyController, obscureText: true, decoration: const InputDecoration(labelText: 'API Key', hintText: 'ألصق مفتاحك هنا')),
        const SizedBox(height: 8), const Text('المفتاح يبقى في ذاكرة التطبيق لهذه الجلسة فقط ولا يتم حفظه في الإعدادات.', style: TextStyle(fontSize: 11, color: Colors.white54)),
        const SizedBox(height: 16), SizedBox(width: double.infinity, child: FilledButton(onPressed: () { setState(() { apiKey = keyController.text.trim(); provider = selected; }); Navigator.pop(ctx); }, child: const Text('حفظ الإعدادات'))),
      ]),
    )));
    keyController.dispose();
  }

  Future<void> _send() async { final value = input.text.trim(); if (value.isEmpty || loading) return; input.clear(); await _sendText(value); }
  Future<void> _sendText(String value) async {
    if (apiKey.isEmpty) { await _configure(); if (apiKey.isEmpty) return; }
    setState(() { history.add({'role': 'user', 'content': value}); loading = true; });
    _scrollDown();
    try {
      final answer = await AiService.ask(provider: provider, apiKey: apiKey, history: List<Map<String, String>>.from(history));
      if (!mounted) return;
      setState(() { history.add({'role': 'assistant', 'content': answer}); loading = false; });
    } catch (e) {
      if (!mounted) return;
      setState(() { history.add({'role': 'assistant', 'content': 'حدث خطأ أثناء الاتصال: $e\nتحقق من المفتاح والإنترنت واسم النموذج.'}); loading = false; });
    }
    _scrollDown();
  }
  void _scrollDown() => WidgetsBinding.instance.addPostFrameCallback((_) { if (scroll.hasClients) scroll.animateTo(scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut); });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('المدرّس الذكي'), Text('AI LEARNING ENGINE', style: TextStyle(fontSize: 9, color: shadowCyan, letterSpacing: 1.5))]), actions: [IconButton(tooltip: 'الإعدادات', onPressed: _configure, icon: const Icon(Icons.tune_rounded)), IconButton(tooltip: 'محادثة جديدة', onPressed: () => setState(() => history.clear()), icon: const Icon(Icons.add_comment_outlined))]),
    body: Column(children: [
      if (history.isEmpty) Expanded(child: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF182B43), Color(0xFF211A3D)]), borderRadius: BorderRadius.circular(22)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.auto_awesome, color: shadowCyan, size: 30), SizedBox(height: 12), Text('مدرّسك متاح الآن', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('سأشرح لك، وأسألك، وأعطيك تمارين. لن أعرض الحل مباشرة؛ حاول أولاً ثم اطلب التلميح أو التصحيح.', style: TextStyle(color: Colors.white70, height: 1.6))])),
        const SizedBox(height: 20), const Text('ابدأ بنشاط سريع', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 10),
        _QuickPrompt(icon: Icons.quiz_outlined, title: 'اختبر مستواي', prompt: 'ابدأ اختبار تحديد مستوى في Python من 5 أسئلة، سؤالاً واحداً في كل مرة، وانتظر إجابتي قبل التالي.' , onTap: _sendText),
        _QuickPrompt(icon: Icons.fitness_center, title: 'أعطني تمريناً', prompt: 'أعطني تمرين Python عملياً بمستوى مبتدئ. لا تعرض الحل إلا بعد محاولتي.', onTap: _sendText),
        _QuickPrompt(icon: Icons.school_outlined, title: 'اشرح لي موضوعاً', prompt: 'اسألني أولاً ما الموضوع الذي أريد تعلمه، ثم اشرح بالتدريج مع أمثلة وتمارين.', onTap: _sendText),
        _QuickPrompt(icon: Icons.fact_check_outlined, title: 'صحّح إجابتي', prompt: 'سأرسل لك إجابتي البرمجية. راجعها واشرح الأخطاء واقترح تحسينات آمنة.', onTap: _sendText),
      ])) else Expanded(child: ListView.builder(controller: scroll, padding: const EdgeInsets.all(16), itemCount: history.length + (loading ? 1 : 0), itemBuilder: (context, i) {
        if (i == history.length) return const Align(alignment: Alignment.centerRight, child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2)));
        final msg = history[i]; final user = msg['role'] == 'user';
        return Align(alignment: user ? Alignment.centerLeft : Alignment.centerRight, child: Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14), constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .86), decoration: BoxDecoration(color: user ? shadowPanel2 : const Color(0xFF162D37), borderRadius: BorderRadius.circular(18), border: Border.all(color: (user ? shadowPurple : shadowCyan).withOpacity(.18))), child: SelectableText(msg['content'] ?? '', textDirection: TextDirection.rtl, style: const TextStyle(height: 1.55))));
      })),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 8, 12, 10), child: Row(children: [Expanded(child: TextField(controller: input, minLines: 1, maxLines: 4, textDirection: TextDirection.rtl, onSubmitted: (_) => _send(), decoration: const InputDecoration(hintText: 'اكتب سؤالك أو إجابتك...'))), const SizedBox(width: 8), IconButton.filled(onPressed: loading ? null : _send, icon: const Icon(Icons.send_rounded))]))),
    ]),
  );
}

class _QuickPrompt extends StatelessWidget {
  const _QuickPrompt({required this.icon, required this.title, required this.prompt, required this.onTap});
  final IconData icon; final String title, prompt; final ValueChanged<String> onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(icon, color: shadowCyan), title: Text(title), trailing: const Icon(Icons.arrow_forward_ios, size: 14), onTap: () => onTap(prompt)));
}
