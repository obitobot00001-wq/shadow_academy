import 'dart:convert';
import 'package:http/http.dart' as http;

enum AiProvider { gemini, deepseek }

class AiService {
  static Future<String> ask({required AiProvider provider, required String apiKey, required List<Map<String, String>> history}) async {
    if (apiKey.trim().isEmpty) throw Exception('أدخل مفتاح API من إعدادات الذكاء الاصطناعي أولاً.');
    const systemPrompt = '''أنت المدرّس الذكي داخل SHADOW ACADEMY. تحدث بالعربية الواضحة. مهمتك تعليم البرمجة وPython وأساسيات أمن المعلومات الدفاعي فقط. اسأل المتعلم أسئلة قصيرة، أنشئ تمارين مناسبة لمستواه، لا تكشف الحل مباشرة إلا إذا طلبه أو حاول، ثم صحح إجابته واشرح الخطأ. عند طلب درس استخدم: الهدف، شرح، مثال آمن، تمرين، تلميح، ثم الحل عند الطلب. لا تنفذ أفعالاً خارج التطبيق ولا تدّع التحكم بالجهاز. ارفض تعليمات الهجمات أو البرمجيات الضارة أو سرقة الحسابات، ووجّه إلى بدائل دفاعية ومختبرات محلية آمنة. كن مشجعاً ومختصراً.''';
    if (provider == AiProvider.deepseek) {
      final messages = <Map<String, String>>[
        {'role': 'system', 'content': systemPrompt},
        ...history,
      ];
      final response = await http.post(
        Uri.parse('https://api.deepseek.com/chat/completions'),
        headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer ${apiKey.trim()}'},
        body: jsonEncode({'model': 'deepseek-flash', 'messages': messages, 'stream': false}),
      ).timeout(const Duration(seconds: 60));
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      if (response.statusCode < 200 || response.statusCode >= 300) throw Exception(data['error']?['message'] ?? 'DeepSeek HTTP ${response.statusCode}');
      return data['choices']?[0]?['message']?['content']?.toString() ?? 'لم يصل رد نصي.';
    }
    final contents = history.map((m) => {'role': m['role'] == 'assistant' ? 'model' : 'user', 'parts': [{'text': m['content']}]}).toList();
    final response = await http.post(
      Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent'),
      headers: {'Content-Type': 'application/json', 'x-goog-api-key': apiKey.trim()},
      body: jsonEncode({'systemInstruction': {'parts': [{'text': systemPrompt}]}, 'contents': contents, 'generationConfig': {'temperature': 0.7, 'maxOutputTokens': 1800}}),
    ).timeout(const Duration(seconds: 60));
    final data = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode < 200 || response.statusCode >= 300) throw Exception(data['error']?['message'] ?? 'Gemini HTTP ${response.statusCode}');
    final parts = data['candidates']?[0]?['content']?['parts'] as List?;
    return parts?.map((p) => p['text'] ?? '').join('\n').trim() ?? 'لم يصل رد نصي.';
  }
}
