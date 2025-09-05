import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'aqila_martyrs_page.dart';
import 'homeland_martyrs_page.dart';
import 'about_app_page.dart';
import 'midea_page.dart';

// مزود اللغة لتغيير اللغة داخل التطبيق
class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('ar');
  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (!['ar', 'en', 'fa'].contains(locale.languageCode)) return;
    _locale = locale;
    notifyListeners();
  }
}

// مزود الوضع الليلي
class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

// الترجمة لكل النصوص
class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static Map<String, Map<String, String>> _localizedValues = {
    'ar': {
      'home_title': 'سير المنتجبين',
      'aqila': 'شهداء العقيلة',
      'homeland': 'شهداء الوطن',
      'media': 'شهداء الاعلام',
      'about': 'حول التطبيق',
      'programming': 'قسم البرمجة',
      'settings': 'إعدادات اللغة',
      'dark_mode': 'الوضع الليلي',
    },
    'fa': {
      'home_title': 'سیر المنتجبین',
      'aqila': 'شهدای عقيله',
      'homeland': 'شهدای وطن',
      'media': 'شهدای رسانه',
      'about': 'درباره برنامه',
      'programming': 'بخش برنامه نویسی',
      'settings': 'تنظیمات زبان',
      'dark_mode': 'حالت تاریک',
    },
    'en': {
      'home_title': 'Sir Al-Muntajbeen',
      'aqila': 'Aqila Martyrs',
      'homeland': 'Homeland Martyrs',
      'media': 'Media Martyrs',
      'about': 'About App',
      'programming': 'Programming Section',
      'settings': 'Language Settings',
      'dark_mode': 'Dark Mode',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

// التطبيق الرئيسي
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final langProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: langProvider.locale,
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
        Locale('fa'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
      darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}

// صفحة رئيسية مع الأزرار
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final langProvider = Provider.of<LanguageProvider>(context);
    final loc = AppLocalizations(langProvider.locale);

    // قائمة الأزرار مع مفتاح الترجمة والأيقونة والصفحة المستهدفة
    List<Map<String, dynamic>> buttons = [
      {
        'key': 'aqila',
        'icon': Icons.outlined_flag,
        'page': const AqilaMartyrsPage(),
      },
      {
        'key': 'homeland',
        'icon': Icons.home_rounded,
        'page': const HomelandMartyrsPage(),
      },
      {
        'key': 'media',
        'icon': Icons.ad_units_outlined,
        'page': const MideaPage(),
      },
      {
        'key': 'about',
        'icon': Icons.info_rounded,
        'page': const AboutAppPage(),
      },
      {
        'key': 'settings', // زر إعدادات اللغة
        'icon': Icons.language,
        'page': const LanguageSettingsPage(),
      },
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6EFEA),
        body: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 32 + 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: media.size.height * 0.01),
                  Text(
                    loc.translate('home_title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      color: Color(0xFF111418),
                    ),
                  ),
                  const SizedBox(height: 22),
                  ...buttons.map((btn) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: OrnateButton(
                      title: loc.translate(btn['key']),
                      icon: btn['icon'],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => btn['page']),
                      ),
                    ),
                  )),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.code, size: 40, color: Color(0xFF3A2A12)),
                    const SizedBox(height: 8),
                    Text(
                      loc.translate('programming'),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF3A2A12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// الزر المزخرف
class OrnateButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const OrnateButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 92,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF7EBDD), Color(0xFFF2E7DA)],
          ),
          border: Border.all(color: const Color(0xFFB67919), width: 2.4),
          boxShadow: const [
            BoxShadow(color: Color(0x3F000000), blurRadius: 12, offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFFE6B3), Color(0xFFCF8E2C)],
                ),
                boxShadow: const [
                  BoxShadow(color: Color(0x33000000), blurRadius: 8, offset: Offset(0, 4)),
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 20,
                    spreadRadius: -6,
                    offset: Offset(0, 14),
                  ),
                ],
              ),
              child: Icon(icon, size: 30, color: const Color(0xFF3A2A12)),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF14181F),
                ),
              ),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}

// صفحة إعدادات اللغة + الوضع الليلي
class LanguageSettingsPage extends StatelessWidget {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final langProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final loc = AppLocalizations(langProvider.locale);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('settings')),
      ),
      body: ListView(
        children: [
          RadioListTile(
            value: 'ar',
            groupValue: langProvider.locale.languageCode,
            title: const Text('العربية'),
            onChanged: (value) => langProvider.setLocale(const Locale('ar')),
          ),
          RadioListTile(
            value: 'en',
            groupValue: langProvider.locale.languageCode,
            title: const Text('English'),
            onChanged: (value) => langProvider.setLocale(const Locale('en')),
          ),
          RadioListTile(
            value: 'fa',
            groupValue: langProvider.locale.languageCode,
            title: const Text('فارسی'),
            onChanged: (value) => langProvider.setLocale(const Locale('fa')),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: Text(loc.translate('dark_mode')),
            trailing: Switch(
              value: themeProvider.isDark,
              onChanged: (_) => themeProvider.toggleTheme(),
            ),
          ),
        ],
      ),
    );
  }
}
