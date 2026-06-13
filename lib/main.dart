import 'package:flutter/material.dart';

void main() {
  runApp(const EducationalApp());
}

class EducationalApp extends StatelessWidget {
  const EducationalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تعلم الرياضيات',
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}

// ============================================================
// شاشة تسجيل الدخول
// ============================================================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.purple],
          ),
        ),
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.school, size: 70, color: Colors.blue),
                  const SizedBox(height: 10),
                  const Text(
                    'تطبيق تعلم الرياضيات',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'الصف الثاني الأساسي',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LessonsScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'بدء التعلم',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// قائمة الدروس
// ============================================================
class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  final List<Map<String, dynamic>> lessons = const [
    {'title': 'الجمع (بدون حمل)', 'icon': Icons.add, 'color': Colors.green},
    {'title': 'الجمع (مع حمل)', 'icon': Icons.add_box, 'color': Colors.orange},
    {'title': 'الطرح (بدون استلاف)', 'icon': Icons.remove, 'color': Colors.red},
    {
      'title': 'الطرح (مع استلاف)',
      'icon': Icons.remove_circle,
      'color': Colors.purple,
    },
    {
      'title': 'المسائل الكلامية',
      'icon': Icons.chat_bubble,
      'color': Colors.teal,
    },
    {
      'title': 'التحدي العام',
      'icon': Icons.emoji_events,
      'color': Colors.amber,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر الدرس'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.lightBlue],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: lessons.length,
          itemBuilder: (context, index) {
            final lesson = lessons[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: lesson['color'],
                  child: Icon(lesson['icon'], color: Colors.white),
                ),
                title: Text(
                  lesson['title'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          LessonScreen(lessonTitle: lesson['title']),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

// ============================================================
// شاشة الدرس التفاعلي
// ============================================================
class LessonScreen extends StatefulWidget {
  final String lessonTitle;
  const LessonScreen({super.key, required this.lessonTitle});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  List<bool> answered = [];
  late final List<Map<String, dynamic>> questions;

  // قاموس الأسئلة حسب نوع الدرس
  Map<String, List<Map<String, dynamic>>> getQuestionsByLesson(
    String lessonTitle,
  ) {
    if (lessonTitle == 'الجمع (بدون حمل)') {
      return {
        'questions': [
          {
            'text': '2 + 3 = ?',
            'options': ['4', '5', '6', '7'],
            'answer': 1,
          },
          {
            'text': '1 + 4 = ?',
            'options': ['3', '4', '5', '6'],
            'answer': 2,
          },
          {
            'text': '0 + 7 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 2,
          },
          {
            'text': '3 + 3 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 1,
          },
          {
            'text': '4 + 2 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 1,
          },
        ],
      };
    } else if (lessonTitle == 'الجمع (مع حمل)') {
      return {
        'questions': [
          {
            'text': '8 + 3 = ?',
            'options': ['10', '11', '12', '13'],
            'answer': 1,
          },
          {
            'text': '7 + 5 = ?',
            'options': ['10', '11', '12', '13'],
            'answer': 2,
          },
          {
            'text': '9 + 2 = ?',
            'options': ['10', '11', '12', '13'],
            'answer': 1,
          },
          {
            'text': '6 + 6 = ?',
            'options': ['10', '11', '12', '13'],
            'answer': 2,
          },
          {
            'text': '8 + 8 = ?',
            'options': ['14', '15', '16', '17'],
            'answer': 2,
          },
          {
            'text': '9 + 9 = ?',
            'options': ['16', '17', '18', '19'],
            'answer': 2,
          },
          {
            'text': '19 + 1 = ?',
            'options': ['18', '19', '20', '21'],
            'answer': 2,
          },
          {
            'text': '15 + 7 = ?',
            'options': ['20', '21', '22', '23'],
            'answer': 2,
          },
        ],
      };
    } else if (lessonTitle == 'الطرح (بدون استلاف)') {
      return {
        'questions': [
          {
            'text': '5 - 2 = ?',
            'options': ['2', '3', '4', '5'],
            'answer': 1,
          },
          {
            'text': '9 - 4 = ?',
            'options': ['3', '4', '5', '6'],
            'answer': 2,
          },
          {
            'text': '7 - 1 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 1,
          },
          {
            'text': '8 - 3 = ?',
            'options': ['4', '5', '6', '7'],
            'answer': 1,
          },
          {
            'text': '6 - 2 = ?',
            'options': ['3', '4', '5', '6'],
            'answer': 1,
          },
        ],
      };
    } else if (lessonTitle == 'الطرح (مع استلاف)') {
      return {
        'questions': [
          {
            'text': '12 - 5 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 2,
          },
          {
            'text': '15 - 7 = ?',
            'options': ['6', '7', '8', '9'],
            'answer': 2,
          },
          {
            'text': '13 - 4 = ?',
            'options': ['7', '8', '9', '10'],
            'answer': 2,
          },
          {
            'text': '20 - 6 = ?',
            'options': ['12', '13', '14', '15'],
            'answer': 2,
          },
          {
            'text': '18 - 9 = ?',
            'options': ['7', '8', '9', '10'],
            'answer': 2,
          },
        ],
      };
    } else if (lessonTitle == 'المسائل الكلامية') {
      return {
        'questions': [
          {
            'text': 'لدى أحمد 3 تفاحات، أعطته أمه 2 تفاحتين. كم أصبح معه؟',
            'options': ['4', '5', '6', '7'],
            'answer': 1,
          },
          {
            'text':
                'كان مع سارة 7 ريالات، اشترت قلماً بـ 3 ريالات. كم بقي معها؟',
            'options': ['2', '3', '4', '5'],
            'answer': 2,
          },
          {
            'text': 'في حديقة 8 زهور، قطفت سلمى 3 زهور. كم زهرة بقيت؟',
            'options': ['4', '5', '6', '7'],
            'answer': 1,
          },
          {
            'text': 'لدى محمد 6 أقلام، أعطاه أخوه 4 أقلام أخرى. كم أصبح معه؟',
            'options': ['8', '9', '10', '11'],
            'answer': 2,
          },
          {
            'text': 'كان في الحافلة 15 راكباً، نزل 7 منهم. كم راكباً بقي؟',
            'options': ['6', '7', '8', '9'],
            'answer': 2,
          },
        ],
      };
    } else {
      // التحدي العام (أسئلة متنوعة)
      return {
        'questions': [
          {
            'text': '4 + 4 = ?',
            'options': ['6', '7', '8', '9'],
            'answer': 2,
          },
          {
            'text': '10 - 3 = ?',
            'options': ['5', '6', '7', '8'],
            'answer': 2,
          },
          {
            'text': '6 + 5 = ?',
            'options': ['10', '11', '12', '13'],
            'answer': 1,
          },
          {
            'text': '14 - 6 = ?',
            'options': ['6', '7', '8', '9'],
            'answer': 2,
          },
          {
            'text': '9 + 7 = ?',
            'options': ['14', '15', '16', '17'],
            'answer': 2,
          },
          {
            'text': '17 - 8 = ?',
            'options': ['7', '8', '9', '10'],
            'answer': 2,
          },
          {
            'text': '5 + 8 = ?',
            'options': ['11', '12', '13', '14'],
            'answer': 2,
          },
          {
            'text': '20 - 4 = ?',
            'options': ['14', '15', '16', '17'],
            'answer': 1,
          },
        ],
      };
    }
  }

  @override
  void initState() {
    super.initState();
    questions = getQuestionsByLesson(widget.lessonTitle)['questions']!;
    answered = List.filled(questions.length, false);
  }

  void checkAnswer(int selectedIndex) {
    if (answered[currentQuestionIndex]) return;

    final question = questions[currentQuestionIndex];
    bool isCorrect = selectedIndex == question['answer'];

    setState(() {
      answered[currentQuestionIndex] = true;
      if (isCorrect) {
        score++;
      }
    });

    // عرض التغذية الراجعة
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Icon(
          isCorrect ? Icons.emoji_emotions : Icons.sentiment_dissatisfied,
          color: isCorrect ? Colors.green : Colors.red,
          size: 50,
        ),
        content: Text(
          isCorrect
              ? '🎉 إجابة صحيحة! أحسنت 🎉'
              : '😢 إجابة خاطئة... حاول مرة أخرى في السؤال القادم 😢',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (currentQuestionIndex + 1 < questions.length) {
                setState(() {
                  currentQuestionIndex++;
                });
              } else {
                _finishLesson();
              }
            },
            child: const Text('التالي', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  void _finishLesson() {
    int total = questions.length;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('🏆 انتهى الدرس 🏆'),
        content: Text(
          'درجتك: $score من $total\n\n${_getStarMessage()}',
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // إغلاق الـ Dialog
              Navigator.pop(context); // العودة إلى قائمة الدروس
            },
            child: const Text('رجوع', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  String _getStarMessage() {
    int total = questions.length;
    if (score == total) return '🌟🌟🌟 ممتاز! حصلت على 3 نجوم';
    if (score >= total - 1) return '🌟🌟 جيد جداً! حصلت على نجمتين';
    if (score >= total - 2) return '🌟 جيد! حصلت على نجمة';
    return '💪 حاول مرة أخرى لتحسين نتيجتك';
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];
    int total = questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lessonTitle),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'الدرجة: $score / $total',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // شريط التقدم
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / total,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
              minHeight: 10,
            ),
            const SizedBox(height: 40),

            // السؤال
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Text(
                  question['text'],
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // الخيارات
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 2.5,
                ),
                itemCount: question['options'].length,
                itemBuilder: (context, idx) {
                  return ElevatedButton(
                    onPressed: answered[currentQuestionIndex]
                        ? null
                        : () => checkAnswer(idx),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      question['options'][idx],
                      style: const TextStyle(fontSize: 22),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
