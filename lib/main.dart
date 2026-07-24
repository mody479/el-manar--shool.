import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ElManarSchoolApp());
}

enum AppThemePalette { navyGold, emeraldGreen, sapphireBlue, darkTheme }

class ElManarSchoolApp extends StatefulWidget {
  const ElManarSchoolApp({super.key});

  @override
  State<ElManarSchoolApp> createState() => _ElManarSchoolAppState();
}

class _ElManarSchoolAppState extends State<ElManarSchoolApp> {
  AppThemePalette _currentPalette = AppThemePalette.navyGold;
  Locale _currentLocale = const Locale('ar', 'EG');

  void _changePalette(AppThemePalette palette) {
    setState(() {
      _currentPalette = palette;
    });
  }

  void _changeLanguage(String langCode) {
    setState(() {
      _currentLocale = Locale(
        langCode,
        langCode == 'ar' ? 'EG' : (langCode == 'en' ? 'US' : 'FR'),
      );
    });
  }

  ThemeData _getThemeData() {
    switch (_currentPalette) {
      case AppThemePalette.emeraldGreen:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          primaryColor: const Color(0xFF064E3B),
          scaffoldBackgroundColor: const Color(0xFFF0FDF4),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF064E3B),
            primary: const Color(0xFF064E3B),
            secondary: const Color(0xFFFBBF24),
          ),
          textTheme: GoogleFonts.cairoTextTheme(),
        );
      case AppThemePalette.sapphireBlue:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          primaryColor: const Color(0xFF1E3A8A),
          scaffoldBackgroundColor: const Color(0xFFEFF6FF),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1E3A8A),
            primary: const Color(0xFF1E3A8A),
            secondary: const Color(0xFFF59E0B),
          ),
          textTheme: GoogleFonts.cairoTextTheme(),
        );
      case AppThemePalette.darkTheme:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primaryColor: const Color(0xFF070D18),
          scaffoldBackgroundColor: const Color(0xFF0B1322),
          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: const Color(0xFFD4AF37),
            primary: const Color(0xFFD4AF37),
            secondary: const Color(0xFF0B1D3A),
          ),
          textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme),
        );
      case AppThemePalette.navyGold:
        return ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          primaryColor: const Color(0xFF0B1D3A),
          scaffoldBackgroundColor: const Color(0xFFF8FAFC),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0B1D3A),
            primary: const Color(0xFF0B1D3A),
            secondary: const Color(0xFFD4AF37),
          ),
          textTheme: GoogleFonts.cairoTextTheme(),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مدرسة المنار الإسلامية لغات',
      debugShowCheckedModeBanner: false,
      locale: _currentLocale,
      supportedLocales: const [
        Locale('ar', 'EG'),
        Locale('en', 'US'),
        Locale('fr', 'FR'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: _getThemeData(),
      home: MainHomeScreen(
        currentPalette: _currentPalette,
        onPaletteChanged: _changePalette,
        onLangChanged: _changeLanguage,
        currentLang: _currentLocale.languageCode,
      ),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  final AppThemePalette currentPalette;
  final ValueChanged<AppThemePalette> onPaletteChanged;
  final ValueChanged<String> onLangChanged;
  final String currentLang;

  const MainHomeScreen({
    super.key,
    required this.currentPalette,
    required this.onPaletteChanged,
    required this.onLangChanged,
    required this.currentLang,
  });

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final String _fbUrl = 'https://www.facebook.com/share/1DDVXP9CA1/';
  final String _waUrl = 'https://wa.me/20237493663';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _openUrl(String urlString) async {
    final Uri uri = Uri.parse(urlString);
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('تعذر فتح الرابط: $urlString')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ أثناء فتح الرابط: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const goldAccent = Color(0xFFD4AF37);
    final primaryNavy = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryNavy,
        elevation: 4,
        title: const Row(
          children: [
            Icon(Icons.school, color: goldAccent, size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مدرسة المنار الإسلامية لغات',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'EL- MANAR ISLAMIC LANGUAGE SCHOOL | GIZA • "علم... قيم... إبداع"',
                    style: TextStyle(color: goldAccent, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Language Switcher Dropdown
          DropdownButton<String>(
            value: widget.currentLang,
            dropdownColor: primaryNavy,
            underline: const SizedBox(),
            icon: const Icon(Icons.language, color: goldAccent),
            items: const [
              DropdownMenuItem(value: 'ar', child: Text('🇪🇬 عربية', style: TextStyle(color: Colors.white, fontSize: 12))),
              DropdownMenuItem(value: 'en', child: Text('🇬🇧 English', style: TextStyle(color: Colors.white, fontSize: 12))),
              DropdownMenuItem(value: 'fr', child: Text('🇫🇷 Français', style: TextStyle(color: Colors.white, fontSize: 12))),
            ],
            onChanged: (val) {
              if (val != null) widget.onLangChanged(val);
            },
          ),
          // Theme Palette Switcher Menu
          PopupMenuButton<AppThemePalette>(
            icon: const Icon(Icons.palette, color: goldAccent),
            color: primaryNavy,
            onSelected: widget.onPaletteChanged,
            itemBuilder: (context) => const [
              PopupMenuItem(value: AppThemePalette.navyGold, child: Text('الكحلي والذهبي (الملكي)', style: TextStyle(color: Colors.white))),
              PopupMenuItem(value: AppThemePalette.emeraldGreen, child: Text('الزمردي الأكاديمي (أخضر)', style: TextStyle(color: Colors.white))),
              PopupMenuItem(value: AppThemePalette.sapphireBlue, child: Text('السفير الملكي (أزرق)', style: TextStyle(color: Colors.white))),
              PopupMenuItem(value: AppThemePalette.darkTheme, child: Text('الوضع الليلي (Dark)', style: TextStyle(color: Colors.white))),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: goldAccent,
          labelColor: goldAccent,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.home), text: 'الرئيسية والإعلان'),
            Tab(icon: Icon(Icons.star), text: 'ميزات المدرسة'),
            Tab(icon: Icon(Icons.calendar_month), text: 'الاختبارات'),
            Tab(icon: FaIcon(FontAwesomeIcons.facebook), text: 'الفيسبوك'),
            Tab(icon: Icon(Icons.contact_phone), text: 'التواصل'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHomeTab(goldAccent, primaryNavy),
          _buildFeaturesTab(goldAccent, primaryNavy),
          _buildExamsTab(goldAccent, primaryNavy),
          _buildFacebookTab(goldAccent, primaryNavy),
          _buildContactTab(goldAccent, primaryNavy),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        color: primaryNavy,
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: goldAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: goldAccent),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.workspace_premium, color: goldAccent, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'صنع بواسطة الطالب: محمد مدحت محمود',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Home Tab with Official Promo Announcement
  Widget _buildHomeTab(Color goldAccent, Color primaryNavy) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Official Announcement Card
          Card(
            color: goldAccent,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text('🌟 الإعلان الرسمي: ميزات مدرسة المنار الإسلامية لغات 2026', style: TextStyle(color: Color(0xFF0B1D3A), fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  const Text('انضموا إلينا لتجربة تعليمية رائدة تجمع بين اللغات المرتفعة Macmillan/O-Level وتحفيظ القرآن ومعامل الابتكارات STEAM.', style: TextStyle(color: Color(0xFF0B1D3A), fontSize: 13)),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0B1D3A), foregroundColor: Colors.white),
                    onPressed: () => _openUrl(_fbUrl),
                    icon: const FaIcon(FontAwesomeIcons.facebook, size: 16),
                    label: const Text('مشاهدة الإعلان على الفيسبوك'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: primaryNavy,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('مدرسة المنار الإسلامية لغات', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('علم... قيم... إبداع ✨', style: TextStyle(color: goldAccent, fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text(
                    '2 ش عمر بن عبد العزيز، بجوار مسجد أنس بن مالك، المهندسين - حي العجوزة - الجيزة.\nهاتف: 0237493663 / 0237618318 / 0237490954',
                    style: TextStyle(color: Colors.white70, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // School Features Grid Tab
  Widget _buildFeaturesTab(Color goldAccent, Color primaryNavy) {
    final List<Map<String, dynamic>> features = [
      {'icon': Icons.language, 'title': 'مناهج لغات متطورة', 'desc': 'تدريس إنجليزي مستوى مرتفع Macmillan وO-Level ولغة فرنسية وألمانية.'},
      {'icon': Icons.menu_book, 'title': 'برنامج القرآن والأخلاق', 'desc': 'تحفيظ القرآن الكريم كاملاً وتجويده مع التوعية السلوكية والأخلاقية الرفيعة.'},
      {'icon': Icons.science, 'title': 'معامل STEAM والتكنولوجيا', 'desc': 'معامل روبوتات وعلوم ولغات حاسوبية حديثة لتنمية مهارات التفكير والابتكار.'},
      {'icon': Icons.directions_bus, 'title': 'أتوبيسات مجهزة وآمنة', 'desc': 'تغطية نقل مريحة لطلاب المهندسين والعجوزة والدقي والجيزة تحت رقابة كاملة.'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final feat = features[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(backgroundColor: primaryNavy, child: Icon(feat['icon'], color: goldAccent)),
            title: Text(feat['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(feat['desc']),
          ),
        );
      },
    );
  }

  // Exams Tab
  Widget _buildExamsTab(Color goldAccent, Color primaryNavy) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: CircleAvatar(backgroundColor: primaryNavy, child: Icon(Icons.assignment, color: goldAccent)),
            title: const Text('KG1 & KG2 (رياض الأطفال)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('الأحد 10 مايو - English & Discover'),
          ),
        ),
        Card(
          child: ListTile(
            leading: CircleAvatar(backgroundColor: primaryNavy, child: Icon(Icons.assignment, color: goldAccent)),
            title: const Text('المرحلة الابتدائية (1 - 6)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('السبت 16 مايو - اللغة العربية والتربية الدينية / English Macmillan'),
          ),
        ),
        Card(
          child: ListTile(
            leading: CircleAvatar(backgroundColor: primaryNavy, child: Icon(Icons.assignment, color: goldAccent)),
            title: const Text('المرحلة الإعدادية (1 - 3)', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('السبت 23 مايو - العربية، English Advanced & Math'),
          ),
        ),
      ],
    );
  }

  // Facebook Tab
  Widget _buildFacebookTab(Color goldAccent, Color primaryNavy) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const FaIcon(FontAwesomeIcons.facebook, size: 60, color: Color(0xFF1877F2)),
          const SizedBox(height: 16),
          const Text('EL- Manar Islamic Language School | Giza', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text('"علم... قيم... إبداع" ✨', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1877F2), foregroundColor: Colors.white),
            onPressed: () => _openUrl(_fbUrl),
            icon: const FaIcon(FontAwesomeIcons.facebook),
            label: const Text('زيارة صفحة الفيسبوك الرسمية'),
          ),
        ],
      ),
    );
  }

  // Contact Tab
  Widget _buildContactTab(Color goldAccent, Color primaryNavy) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: Icon(Icons.location_on, color: primaryNavy),
            title: const Text('موقع المدرسة'),
            subtitle: const Text('2 ش عمر بن عبد العزيز، بجوار مسجد أنس بن مالك، المهندسين - حي العجوزة - الجيزة'),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.phone, color: primaryNavy),
            title: const Text('الهواتف الأرضية'),
            subtitle: const Text('0237493663 - 0237618318 - 0237490954'),
          ),
        ),
        Card(
          child: ListTile(
            leading: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green),
            title: const Text('مراسلة الواتساب'),
            subtitle: const Text('اضغط هنا لمراسلة إدارة المدرسة فوراً'),
            onTap: () => _openUrl(_waUrl),
          ),
        ),
      ],
    );
  }
}
