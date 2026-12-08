import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مكتبة مجالس الجامعة',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF67428C),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.local_library,
                size: 100,
                color: Color(0xFF67428C),
              ),
              const SizedBox(height: 20),
              const Text(
                'مكتبة مجالس الجامعة',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              const Text('University Majalis Library'),
              const SizedBox(height: 15),
              const Text('إعداد الطالبة: رغد | Raghad'),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterPage(),
                    ),
                  );
                },
                child: const Text('إنشاء حساب'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                child: const Text('تسجيل الدخول'),
              ),
            ],
          ),
        ),
      ), // Center
    ); // Scaffold
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'اسم المستخدم',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LibraryPage()),
                );
              },
              child: const Text('دخول'),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إنشاء حساب')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'اسم المستخدم',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم إنشاء الحساب بنجاح')),
                );
              },
              child: const Text('إنشاء حساب'),
            ),
          ],
        ),
      ),
    );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final books = [
      'أساسيات البرمجة',
      'قواعد البيانات',
      'تطوير تطبيقات الجوال',
      'هياكل البيانات',
      'الذكاء الاصطناعي',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('مكتبة مجالس الجامعة')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.menu_book),
            title: Text(books[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      SubjectDetailsPage(subject: books[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class SubjectDetailsPage extends StatelessWidget {
  final String subject;

  const SubjectDetailsPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            const {
                  'أساسيات البرمجة':
                      'تعلمي أساسيات البرمجة والمتغيرات والشروط والحلقات.',
                  'قواعد البيانات':
                      'تعرفي على تخزين البيانات وتنظيمها واسترجاعها.',
                  'تطوير تطبيقات الجوال':
                      'تعلمي تصميم وبرمجة تطبيقات الهواتف الذكية.',
                  'هياكل البيانات':
                      'تعرفي على المصفوفات والقوائم وطريقة تنظيم البيانات.',
                  'الذكاء الاصطناعي':
                      'تعلمي كيف تحاكي الأنظمة الذكية التفكير البشري.',
                }[subject] ??
                'ملخص المادة',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
