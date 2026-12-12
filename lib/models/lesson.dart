class Lesson {
  const Lesson({required this.title, required this.level, required this.description, required this.topic, required this.icon});
  final String title, level, description, topic;
  final String icon;
}

const lessons = <Lesson>[
  Lesson(title: 'أساسيات Python', level: 'مبتدئ', description: 'المتغيرات، أنواع البيانات، والطباعة.', topic: 'اشرح أساسيات Python مع أمثلة قصيرة وتمرينين تدريجيين.', icon: '🐍'),
  Lesson(title: 'الشروط والحلقات', level: 'مبتدئ', description: 'if و for و while بطريقة عملية.', topic: 'علّمني الشروط والحلقات في Python مع اختبار تفاعلي.', icon: '🔁'),
  Lesson(title: 'الدوال والقوائم', level: 'متوسط', description: 'تنظيم الكود ومعالجة البيانات.', topic: 'اشرح الدوال والقوائم والقواميس في Python مع تحديات.', icon: '🧩'),
  Lesson(title: 'البرمجة كائنية التوجه', level: 'متوسط', description: 'Classes و Objects و inheritance.', topic: 'علّمني OOP في Python مع أمثلة وتمارين.', icon: '🏗️'),
  Lesson(title: 'أمن التطبيقات', level: 'متقدم', description: 'مبادئ التحقق من المدخلات وحماية البيانات.', topic: 'اشرح أمن التطبيقات والدفاع عنها مع مختبر آمن.', icon: '🛡️'),
  Lesson(title: 'تحليل سجلات النظام', level: 'متقدم', description: 'قراءة السجلات واكتشاف الأنماط المشبوهة.', topic: 'علّمني تحليل سجلات تجريبية واكتشاف مؤشرات الخطر.', icon: '🔎'),
];
