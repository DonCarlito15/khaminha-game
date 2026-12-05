import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ==========================================
// COLORS & CONSTANTS (60-30-10 Rule)
// ==========================================
const Color _warmCream = Color(0xFFFCF8F2);
const Color _friendlyBlue = Color(0xFF4A90E2);
const Color _tangerineOrange = Color(0xFFFF7B54);
const Color _ink = Color(0xFF1F2937);

// Helper widget to center content on large screens (like tablets)
Widget _centeredContent(Widget child, {double maxWidth = 760}) {
  return Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

// ==========================================
// AUDIO MANAGER
// ==========================================
final AudioPlayer _uiAudioPlayer = AudioPlayer(playerId: 'ui_click');

Future<void> playSound(String fileName) async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/$fileName'));
  } catch (e) {
    debugPrint("Error playing sound ($fileName): $e");
  }
}

Future<void> playVictorySound() => playSound('victory.mp3');
Future<void> playStartSound() => playSound('start.mp3');
Future<void> playClickSound() => playSound('click.mp3');
Future<void> playDeleteSound() => playSound('delete.mp3');
Future<void> playClick2Sound() => playSound('click2.mp3');
Future<void> playAboutkSound() => playSound('about.mp3');

void main() {
  runApp(const PartyGameApp());
}

// ==========================================
// DATA MODELS
// ==========================================
class GameItem {
  final String name;
  final String emoji;
  final String author;

  const GameItem(this.name, this.emoji, {this.author = ''});
}

const List<String> avatars = [
  "🦊", "🐼", "🦁", "🐯", "🐸", "🐵", "🐧", "🦉", "🐺", "🐱", "🐶", "🦄",
];

const Map<String, List<GameItem>> gameCategories = {
  "فواكه 🍎": [
    GameItem("تفاحة", "🍎"), GameItem("موز", "🍌"), GameItem("برتقال", "🍊"),
    GameItem("عنب", "🍇"), GameItem("فراولة", "🍓"), GameItem("بطيخ", "🍉"),
    GameItem("كيوي", "🥝"), GameItem("مانجو", "🥭"), GameItem("خوخ", "🍑"),
    GameItem("أناناس", "🍍"), GameItem("ليمون", "🍋"), GameItem("كرز", "🍒"),
    GameItem("إجاص", "🍐"), GameItem("جوز الهند", "🥥"), GameItem("طماطم", "🍅"),
    GameItem("باذنجان", "🍆"), GameItem("شمام", "🍈"), GameItem("أفوكادو", "🥑"),
    GameItem("توت أزرق", "🫐"), GameItem("فلفل حار", "🌶️"), GameItem("ذرة", "🌽"),
    GameItem("جزر", "🥕"), GameItem("بطاطس", "🥔"), GameItem("بصل", "🧅"),
    GameItem("ثوم", "🧄"), GameItem("خيار", "🥒"), GameItem("خس", "🥬"),
    GameItem("بروكلي", "🥦"), GameItem("فطر", "🍄"), GameItem("فول سوداني", "🥜"),
    GameItem("كستناء", "🌰"), GameItem("خبز", "🍞"), GameItem("كرواسون", "🥐"),
    GameItem("بقلاوة", "🥮"), GameItem("كيك", "🎂"), GameItem("كعكة", "🧁"),
    GameItem("شوكولاتة", "🍫"), GameItem("حلوى", "🍬"), GameItem("مصاصة", "🍭"),
    GameItem("عسل", "🍯"), GameItem("آيس كريم", "🍦"), GameItem("دونات", "🍩"),
    GameItem("كوكيز", "🍪"), GameItem("فشار", "🍿"), GameItem("جبن", "🧀"),
    GameItem("بيض", "🥚"), GameItem("حليب", "🥛"), GameItem("عصير", "🧃"),
    GameItem("شاي", "🍵"), GameItem("قهوة", "☕"), GameItem("ماء", "💧"),
    GameItem("ليموناضة", "🍹"), GameItem("كولا", "🥤"), GameItem("أرز", "🍚"),
    GameItem("مكرونة", "🍝"), GameItem("بيتزا", "🍕"), GameItem("برجر", "🍔"),
    GameItem("بطاطس مقلية", "🍟"), GameItem("ساندويتش", "🥪"), GameItem("تاكو", "🌮"),
    GameItem("سوشي", "🍣"), GameItem("دجاج مشوي", "🍗"), GameItem("لحم", "🥩"),
    GameItem("سمك", "🐟"), GameItem("جمبري", "🍤"), GameItem("كرات اللحم", "🍡"),
    GameItem("سلطة", "🥗"), GameItem("شوربة", "🥣"), GameItem("زيت", "🫒"),
    GameItem("ملح", "🧂"), GameItem("فلفل أسود", "🥄"), GameItem("سكر", "🍬"),
    GameItem("دقيق", "🌾"), GameItem("شوفان", "🥣"), GameItem("بندق", "🌰"),
    GameItem("لوز", "🌰"), GameItem("فستق", "🌰"), GameItem("كاجو", "🌰"),
    GameItem("زبيب", "🍇"), GameItem("تمر", "🌴"), GameItem("تين", "🍈"),
  ],
  "حيوانات 🦁": [
    GameItem("أسد", "🦁"), GameItem("نمر", "🐯"), GameItem("دب", "🐻"),
    GameItem("قطة", "🐱"), GameItem("كلب", "🐶"), GameItem("فأر", "🐭"),
    GameItem("أرنب", "🐰"), GameItem("ثعلب", "🦊"), GameItem("باندا", "🐼"),
    GameItem("كوالا", "🐨"), GameItem("قرد", "🐵"), GameItem("دجاجة", "🐔"),
    GameItem("بطة", "🦆"), GameItem("بومة", "🦉"), GameItem("خفاش", "🦇"),
    GameItem("ذئب", "🐺"), GameItem("خنزير", "🐷"), GameItem("ضفدع", "🐸"),
    GameItem("فهد", "🐆"), GameItem("حمار وحشي", "🦓"), GameItem("زرافة", "🦒"),
    GameItem("فيل", "🐘"), GameItem("وحيد القرن", "🦏"), GameItem("جمل", "🐪"),
    GameItem("حصان", "🐴"), GameItem("ثور", "🐮"), GameItem("خروف", "🐑"),
    GameItem("ماعز", "🐐"), GameItem("غزال", "🦌"), GameItem("فقمة", "🦭"),
    GameItem("سمكة", "🐟"), GameItem("حوت", "🐳"), GameItem("دلفين", "🐬"),
    GameItem("قرش", "🦈"), GameItem("أخطبوط", "🐙"), GameItem("سلحفاة", "🐢"),
    GameItem("ثعبان", "🐍"), GameItem("تمساح", "🐊"), GameItem("ديناصور", "🦖"),
    GameItem("عقرب", "🦂"), GameItem("فراشة", "🦋"), GameItem("نحلة", "🐝"),
    GameItem("نملة", "🐜"), GameItem("عنكبوت", "🕷️"), GameItem("جندب", "🦗"),
    GameItem("صرصور", "🪳"), GameItem("حلزون", "🐌"), GameItem("دودة", "🐛"),
    GameItem("ديك", "🐓"), GameItem("بجعة", "🦢"), GameItem("طاووس", "🦚"),
    GameItem("ببغاء", "🦜"), GameItem("نعامة", "🦤"), GameItem("نسر", "🦅"),
    GameItem("حمامة", "🕊️"), GameItem("عصفور", "🐦"), GameItem("بطريق", "🐧"),
    GameItem("كنغر", "🦘"), GameItem("كسلان", "🦥"), GameItem("قنفذ", "🦔"),
    GameItem("سنجاب", "🐿️"), GameItem("قضاعة", "🦦"), GameItem("ظربان", "🦨"),
    GameItem("غوريلا", "🦍"), GameItem("جمل ذو سنامين", "🐫"), GameItem("لاما", "🦙"),
    GameItem("حصان سباق", "🏇"), GameItem("كلب بوليسي", "🐕‍🦺"), GameItem("قط اسكتلندي", "🐈"),
    GameItem("دب قطبي", "🐻‍❄️"), GameItem("دودة قز", "🐛"), GameItem("يعسوب", "🪰"),
    GameItem("بعوضة", "🦟"), GameItem("عناكب", "🕸️"), GameItem("خنفساء", "🪲"),
    GameItem("حمار", "🫏"), GameItem("ديك رومي", "🦃"), GameItem("أوزة", "🦆"),
  ],
  "أغراض 🎒": [
    GameItem("قلم", "🖊️"), GameItem("كتاب", "📚"), GameItem("هاتف", "📱"),
    GameItem("ساعة", "⌚"), GameItem("نظارة", "👓"), GameItem("مفتاح", "🔑"),
    GameItem("مقص", "✂️"), GameItem("حقيبة", "🎒"), GameItem("حاسوب", "💻"),
    GameItem("كاميرا", "📷"), GameItem("تلفاز", "📺"), GameItem("راديو", "📻"),
    GameItem("مصباح", "💡"), GameItem("شمعة", "🕯️"), GameItem("كرسي", "🪑"),
    GameItem("طاولة", "🛋️"), GameItem("سرير", "🛏️"), GameItem("باب", "🚪"),
    GameItem("نافذة", "🪟"), GameItem("سلم", "🪜"), GameItem("مطرقة", "🔨"),
    GameItem("مفتاح ربط", "🔧"), GameItem("مفك", "🪛"), GameItem("مسامير", "🔩"),
    GameItem("سلسلة", "⛓️"), GameItem("قفل", "🔒"), GameItem("صندوق", "📦"),
    GameItem("رسالة", "✉️"), GameItem("ملعقة", "🥄"), GameItem("شوكة", "🍴"),
    GameItem("سكين", "🔪"), GameItem("صحن", "🍽️"), GameItem("كوب", "🥤"),
    GameItem("إبريق", "🫖"), GameItem("مقلاة", "🍳"), GameItem("وعاء", "🥣"),
    GameItem("مقشة", "🧹"), GameItem("سلة مهملات", "🗑️"), GameItem("دلو", "🪣"),
    GameItem("صابون", "🧼"), GameItem("فرشاة أسنان", "🪥"), GameItem("مناديل", "🧻"),
    GameItem("مرآة", "🪞"), GameItem("مشط", "💈"), GameItem("مظلة", "☂️"),
    GameItem("حزام", "🧥"), GameItem("قبعة", "🧢"), GameItem("حذاء", "👟"),
    GameItem("قفاز", "🧤"), GameItem("جوارب", "🧦"), GameItem("تيشيرت", "👕"),
    GameItem("بنطال", "👖"), GameItem("فستان", "👗"), GameItem("خاتم", "💍"),
    GameItem("عقد", "📿"), GameItem("تاج", "👑"), GameItem("محفظة", "👛"),
    GameItem("نقود", "💵"), GameItem("بطاقة بنكية", "💳"), GameItem("خريطة", "🗺️"),
    GameItem("بوصلة", "🧭"), GameItem("حبل", "🪢"), GameItem("ساعة رملية", "⏳"),
    GameItem("منبه", "⏰"), GameItem("بطارية", "🔋"), GameItem("شاحن", "🔌"),
    GameItem("مروحة", "🪭"), GameItem("مكيف", "❄️"), GameItem("حاسوب محمول", "💻"),
    GameItem("ماوس", "🖱️"), GameItem("لوحة مفاتيح", "⌨️"), GameItem("طابعة", "🖨️"),
    GameItem("سماعة", "🎧"), GameItem("ميكروفون", "🎤"), GameItem("جيتار", "🎸"),
    GameItem("بيانو", "🎹"), GameItem("طبل", "🥁"), GameItem("بوق", "🎺"),
    GameItem("كرة قدم", "⚽"), GameItem("كرة سلة", "🏀"), GameItem("تنس", "🎾"),
    GameItem("طائرة ورقية", "🪁"), GameItem("دمية", "🧸"),
  ],
  "أماكن 🏥": [
    GameItem("مدرسة", "🏫"), GameItem("مستشفى", "🏥"), GameItem("حديقة", "🏞️"),
    GameItem("مطعم", "🍽️"), GameItem("مطار", "✈️"), GameItem("شاطئ", "🏖️"),
    GameItem("مقهى", "☕"), GameItem("ملعب", "🏟️"), GameItem("بيت", "🏠"),
    GameItem("مسجد", "🕌"), GameItem("كنيسة", "⛪"), GameItem("معبد", "🛕"),
    GameItem("بنك", "🏦"), GameItem("متحف", "🏛️"), GameItem("مكتبة", "📚"),
    GameItem("سوق", "🛒"), GameItem("محطة قطار", "🚉"), GameItem("جسر", "🌉"),
    GameItem("ناطحة سحاب", "🏙️"), GameItem("قلعة", "🏰"), GameItem("برج إيفل", "🗼"),
    GameItem("فندق", "🏨"), GameItem("مدينة ملاهي", "🎡"), GameItem("حديقة حيوانات", "🦁"),
    GameItem("سينما", "🎬"), GameItem("صالة رياضية", "🏋️"), GameItem("مسبح", "🏊"),
    GameItem("صحراء", "🏜️"), GameItem("جبل", "⛰️"), GameItem("كهف", "🕳️"),
    GameItem("غابة", "🌲"), GameItem("نهر", "🏞️"), GameItem("بحر", "🌊"),
    GameItem("جزيرة", "🏝️"), GameItem("بركان", "🌋"), GameItem("محطة فضاء", "🚀"),
    GameItem("مزرعة", "🚜"), GameItem("مصنع", "🏭"), GameItem("ميناء", "⚓"),
    GameItem("مخبز", "🥐"), GameItem("صيدلية", "💊"), GameItem("مركز شرطة", "🚓"),
    GameItem("محطة إطفاء", "🚒"), GameItem("مبنى", "🏢"), GameItem("منزل ريفي", "🏡"),
    GameItem("خيمة", "⛺"), GameItem("محطة وقود", "⛽"), GameItem("موقف سيارات", "🅿️"),
    GameItem("مدينة ألعاب", "🎢"), GameItem("محمية طبيعية", "🦌"), GameItem("برج", "🏗️"),
    GameItem("كوبري", "🌉"), GameItem("محطة حافلات", "🚏"), GameItem("مترو", "🚇"),
    GameItem("ميناء طائرات", "🚁"), GameItem("مكتبة عامة", "🏛️"), GameItem("متحف فنون", "🖼️"),
    GameItem("ملعب جولف", "⛳"), GameItem("ملعب تنس", "🎾"), GameItem("مضمار سباق", "🏎️"),
    GameItem("حلبة ملاكمة", "🥊"), GameItem("ساحة", "🏙️"), GameItem("شقة", "🏢"),
    GameItem("قصر", "🏰"), GameItem("مخيم", "🏕️"), GameItem("كازينو", "🎰"),
    GameItem("حانة", "🍻"), GameItem("مطعم وجبات سريعة", "🍔"), GameItem("مخيم جبلي", "🏔️"),
    GameItem("واحة", "🌴"), GameItem("شلال", "🏞️"), GameItem("نافورة", "⛲"),
    GameItem("مزرعة حيوانات", "🐄"), GameItem("حقل", "🌾"), GameItem("بستان", "🍎"),
    GameItem("مغارة", "🦇"), GameItem("جزيرة مهجورة", "🏝️"), GameItem("مسبح أولمبي", "🏊"),
  ],
};

// ==========================================
// MAIN APP
// ==========================================
class PartyGameApp extends StatelessWidget {
  const PartyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خمّنها',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar', 'AE')],
      locale: const Locale('ar', 'AE'),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _friendlyBlue).copyWith(
          primary: _friendlyBlue,
          secondary: _tangerineOrange,
          surface: _warmCream,
        ),
        scaffoldBackgroundColor: _warmCream,
        appBarTheme: const AppBarTheme(
          backgroundColor: _friendlyBlue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        cardColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _tangerineOrange,
            foregroundColor: _ink,
          ),
        ),
        textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: _ink, displayColor: _ink),
      ),
      home: const HomeScreen(),
    );
  }
}

// ==========================================
// CUSTOM HOVER WIDGET
// ==========================================
class HoverScale extends StatefulWidget {
  final Widget child;
  const HoverScale({super.key, required this.child});

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}

// ==========================================
// SCREEN 0: HOME SCREEN
// ==========================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: _centeredContent(
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 24,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {
                            playAboutkSound();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AboutScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "🤔",
                            style: TextStyle(fontSize: 80),
                          ).animate().scale(
                            duration: 800.ms,
                            curve: Curves.bounceOut,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "خمّنها",
                          style: TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.bold,
                            color: _ink,
                          ),
                        ).animate().fadeIn().slideY(
                          begin: -0.5,
                          duration: 600.ms,
                        ),
                        const SizedBox(height: 36),
                        HoverScale(
                          child: _buildMenuButton(
                            context,
                            "ابدأ اللعب",
                            Icons.play_arrow,
                            _tangerineOrange,
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PlayerSetupScreen(),
                              ),
                            ),
                            delay: 200.ms,
                          ),
                        ),
                        const SizedBox(height: 16),
                        HoverScale(
                          child: _buildMenuButton(
                            context,
                            "سجل الحفلات",
                            Icons.history,
                            _tangerineOrange,
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HistoryScreen(),
                              ),
                            ),
                            delay: 400.ms,
                          ),
                        ),
                        const SizedBox(height: 16),
                        HoverScale(
                          child: _buildMenuButton(
                            context,
                            "المتصدرين 🏆",
                            Icons.leaderboard,
                            _tangerineOrange,
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LeaderboardScreen(),
                              ),
                            ),
                            delay: 600.ms,
                          ),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          "لَا تَدَعِ اللَّعِبَ يُلْهِيكَ عَنِ الصَّلَاةِ.",
                          style: TextStyle(
                            fontSize: 16,
                            color: _ink,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 800.ms),
                      ],
                    ),
                  ),
                  maxWidth: 460,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String text,
    IconData icon,
    Color color,
    VoidCallback onTap, {
    required Duration delay,
  }) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          playClickSound();
          onTap();
        },
        icon: Icon(icon, color: _ink),
        label: Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _ink,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ).animate().fadeIn(delay: delay).slideY(begin: 1, curve: Curves.easeOutCubic),
    );
  }
}

// ==========================================
// SCREEN 1: PLAYER SETUP
// ==========================================
class PlayerSetupScreen extends StatefulWidget {
  const PlayerSetupScreen({super.key});

  @override
  State<PlayerSetupScreen> createState() => _PlayerSetupScreenState();
}

class _PlayerSetupScreenState extends State<PlayerSetupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _timeController = TextEditingController(text: "60");
  List<Map<String, String>> _players = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _loadPlayers();
  }

  Future<void> _loadPlayers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedPlayers = prefs.getString('saved_players');
    if (savedPlayers != null) {
      setState(() {
        _players = List<Map<String, String>>.from(
          jsonDecode(savedPlayers).map((e) => Map<String, String>.from(e)),
        );
      });
    }
  }

  Future<void> _savePlayers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_players', jsonEncode(_players));
  }

  void _addPlayer() {
    final name = _nameController.text.trim();
    if (name.isNotEmpty && !_players.any((p) => p['name'] == name)) {
      List<String> usedAvatars = _players.map((p) => p['avatar']!).toList();
      List<String> availableAvatars = avatars
          .where((a) => !usedAvatars.contains(a))
          .toList();

      String newAvatar = availableAvatars.isNotEmpty
          ? availableAvatars[_random.nextInt(availableAvatars.length)]
          : avatars[_random.nextInt(avatars.length)];

      setState(() {
        _players.add({"name": name, "avatar": newAvatar});
        _nameController.clear();
        _savePlayers();
        playClickSound();
      });
    }
  }

  void _removePlayer(int index) {
    setState(() {
      _players.removeAt(index);
      _savePlayers();
      playDeleteSound();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warmCream,
      appBar: AppBar(title: const Text('إعداد اللاعبين'), centerTitle: true),
      body: Container(
        color: _warmCream,
        child: _centeredContent(
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'اسم اللاعب',
                            hintStyle: const TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            prefixIcon: const Icon(Icons.person, color: Colors.grey),
                          ),
                          onSubmitted: (_) => _addPlayer(),
                        ),
                      ).animate().fadeIn().slideY(begin: -1),
                      const SizedBox(width: 10),
                      HoverScale(
                        child: ElevatedButton(
                          onPressed: _addPlayer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _tangerineOrange,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text(
                            'إضافة',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ).animate().fadeIn().slideY(begin: -1),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: _timeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: 'وقت التخمين لكل لاعب (بالثواني)',
                      labelStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      prefixIcon: const Icon(Icons.timer, color: Colors.grey),
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 20),
                  Expanded(
                    child: _players.isEmpty
                        ? const Center(
                            child: Text(
                              'أضف لاعبين للبدء',
                              style: TextStyle(fontSize: 18, color: Colors.black54),
                            ),
                          ).animate().fadeIn()
                        : ListView.builder(
                            itemCount: _players.length,
                            itemBuilder: (context, index) {
                              return Card(
                                elevation: 4,
                                margin: const EdgeInsets.only(bottom: 10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: Colors.deepPurple.shade50,
                                    child: Text(
                                      _players[index]['avatar']!,
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                  ),
                                  title: Text(
                                    _players[index]['name']!,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete, color: _tangerineOrange),
                                    onPressed: () => _removePlayer(index),
                                  ),
                                ),
                              ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 1, curve: Curves.easeOutCubic);
                            },
                          ),
                  ),
                  HoverScale(
                    child: SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _players.length < 2
                            ? null
                            : () {
                                playClickSound();
                                int timeLimit = int.tryParse(_timeController.text) ?? 60;
                                if (timeLimit <= 0) timeLimit = 60;

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CategoryScreen(
                                      players: _players,
                                      timeLimit: timeLimit,
                                    ),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _tangerineOrange,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          'التالي: اختيار الفئة',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 2: CATEGORY SELECTION
// ==========================================
class CategoryScreen extends StatelessWidget {
  final List<Map<String, String>> players;
  final int timeLimit;
  const CategoryScreen({
    super.key,
    required this.players,
    required this.timeLimit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("اختر الفئة"), centerTitle: true),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: _centeredContent(
          ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              HoverScale(
                child: Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: _tangerineOrange, width: 2),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    title: const Text(
                      "مخصصة ✍️",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: _ink,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, color: _ink),
                    onTap: () {
                      playClick2Sound();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CustomCategoryScreen(
                            players: players,
                            timeLimit: timeLimit,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ).animate().fadeIn().scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack),
              ...gameCategories.keys.toList().asMap().entries.map((entry) {
                int index = entry.key;
                String category = entry.value;

                return HoverScale(
                  child: Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      title: Text(
                        category,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, color: _ink),
                      onTap: () {
                        playClick2Sound();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => GameScreen(
                              players: players,
                              categoryName: category,
                              items: gameCategories[category]!,
                              timeLimit: timeLimit,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ).animate().fadeIn(delay: ((index + 1) * 150).ms).scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 2.5: CUSTOM CATEGORY SETUP
// ==========================================
class CustomCategoryScreen extends StatefulWidget {
  final List<Map<String, String>> players;
  final int timeLimit;
  const CustomCategoryScreen({
    super.key,
    required this.players,
    required this.timeLimit,
  });

  @override
  State<CustomCategoryScreen> createState() => _CustomCategoryScreenState();
}

class _CustomCategoryScreenState extends State<CustomCategoryScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emojiController = TextEditingController(text: "🎯");
  List<GameItem> _customItems = [];
  String? _activePlayerName;
  bool _showAddAnimation = false;
  String _lastAddedEmoji = "";

  @override
  void initState() {
    super.initState();
    _loadCustomItems();
  }

  Future<void> _loadCustomItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? saved = prefs.getString('custom_items');
    if (saved != null) {
      List<dynamic> decoded = jsonDecode(saved);
      setState(() {
        _customItems = decoded.map((e) => GameItem(e['name'], e['emoji'], author: e['author'] ?? '')).toList();
      });
    }
  }

  Future<void> _saveCustomItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, String>> data = _customItems.map((e) => {"name": e.name, "emoji": e.emoji, "author": e.author}).toList();
    await prefs.setString('custom_items', jsonEncode(data));
  }

  void _addItem() {
    if (_activePlayerName == null) return;

    final name = _nameController.text.trim();
    final emoji = _emojiController.text.trim();

    if (name.isNotEmpty && !_customItems.any((item) => item.name == name)) {
      String finalEmoji = emoji.isNotEmpty ? emoji : "🎯";

      setState(() {
        _customItems.add(GameItem(name, finalEmoji, author: _activePlayerName!));
        _nameController.clear();
        _emojiController.text = "🎯";
        _lastAddedEmoji = finalEmoji;
        _showAddAnimation = true;
      });

      _saveCustomItems();
      playClickSound();

      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) setState(() => _showAddAnimation = false);
      });
    }
  }

  void _undoLastItem() {
    if (_customItems.isNotEmpty) {
      setState(() {
        _customItems.removeLast();
        _saveCustomItems();
      });
      playDeleteSound();
    }
  }

  void _clearAllItems() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("مسح الكل"),
        content: const Text("هل أنت متأكد أنك تريد حذف جميع العناصر المخصصة؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _customItems.clear();
                _saveCustomItems();
              });
              Navigator.pop(context);
            },
            child: const Text("مسح", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warmCream,
      appBar: AppBar(
        title: const Text("الفئة المخصصة ✍️"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _customItems.isEmpty ? null : _clearAllItems,
            tooltip: "مسح كل العناصر",
          ),
        ],
      ),
      body: Container(
        color: _warmCream,
        child: _centeredContent(
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          hint: const Text("1. اختر اسمك أولاً", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                          value: _activePlayerName,
                          icon: const Icon(Icons.arrow_drop_down, color: Colors.deepPurple),
                          items: widget.players.map((player) {
                            return DropdownMenuItem<String>(
                              value: player['name'],
                              child: Text("${player['avatar']}  ${player['name']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _activePlayerName = value;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    IgnorePointer(
                      ignoring: _activePlayerName == null,
                      child: Opacity(
                        opacity: _activePlayerName == null ? 0.5 : 1.0,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final compact = constraints.maxWidth < 440;
                            final emojiField = SizedBox(
                              width: 70,
                              child: TextField(
                                controller: _emojiController,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 24),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                ),
                              ),
                            );
                            final nameField = TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: 'اسم العنصر (بسرية)',
                                hintStyle: const TextStyle(color: Colors.grey),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                              ),
                              onSubmitted: (_) => _addItem(),
                            );
                            final addButton = HoverScale(
                              child: ElevatedButton(
                                onPressed: _addItem,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _tangerineOrange,
                                  foregroundColor: _ink,
                                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                ),
                                child: const Text('إضافة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              ),
                            );

                            if (compact) {
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      emojiField,
                                      const SizedBox(width: 10),
                                      Expanded(child: nameField),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(width: double.infinity, child: addButton),
                                ],
                              );
                            }

                            return Row(
                              children: [
                                emojiField,
                                const SizedBox(width: 10),
                                Expanded(child: nameField),
                                const SizedBox(width: 10),
                                addButton,
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 350,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 60,
                            child: _showAddAnimation
                                ? Text(_lastAddedEmoji, style: const TextStyle(fontSize: 50))
                                    .animate()
                                    .scale(duration: 300.ms, curve: Curves.easeOutBack)
                                    .slideY(begin: 0, end: 1.5, duration: 500.ms, delay: 300.ms)
                                    .fadeOut(delay: 700.ms)
                                : const SizedBox(),
                          ),
                          Container(
                            padding: const EdgeInsets.all(30),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: _tangerineOrange, width: 4),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10)),
                              ],
                            ),
                            child: const Text("📦", style: TextStyle(fontSize: 70))
                                .animate(target: _showAddAnimation ? 1 : 0)
                                .shake(duration: 400.ms, hz: 3),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (_customItems.isNotEmpty)
                                IconButton(
                                  onPressed: _undoLastItem,
                                  icon: const Icon(Icons.undo, color: _tangerineOrange, size: 30),
                                  tooltip: "حذف آخر عنصر",
                                )
                              else
                                const SizedBox(width: 48),
                              const SizedBox(width: 10),
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    "العناصر: ${_customItems.length}",
                                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _ink),
                                  ).animate(target: _showAddAnimation ? 1 : 0).scale(duration: 300.ms),
                                ),
                              ),
                              const SizedBox(width: 48),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    HoverScale(
                      child: SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: _customItems.length < 2
                              ? null
                              : () {
                                  playClickSound();
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => GameScreen(
                                        players: widget.players,
                                        categoryName: "مخصصة ✍️",
                                        items: _customItems,
                                        timeLimit: widget.timeLimit,
                                      ),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _tangerineOrange,
                            foregroundColor: _ink,
                            disabledBackgroundColor: Colors.grey,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: Text('ابدأ اللعب (${_customItems.length} عناصر)', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 1),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 3: THE GAME
// ==========================================
class GameScreen extends StatefulWidget {
  final List<Map<String, String>> players;
  final String categoryName;
  final List<GameItem> items;
  final int timeLimit;

  const GameScreen({
    super.key,
    required this.players,
    required this.categoryName,
    required this.items,
    required this.timeLimit,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random _random = Random();
  final AudioPlayer _audioPlayer = AudioPlayer();

  late Map<String, int> scores;
  List<Map<String, String>> _availableSeekers = [];
  late List<GameItem> _currentGameItems;

  bool isChoosingPhase = true;
  bool isRevealPhase = false;
  bool _isProcessingGuess = false;
  bool _hasTimerStarted = false;
  int _timeLeft = 0;

  String currentSeekerName = "";
  String currentSeekerAvatar = "";
  GameItem currentItem = const GameItem("", "");
  int currentShot = 1;

  Timer? _choosingTimer;
  Timer? _roundTimer;
  String displayName = "";
  String displayAvatar = "🎲";

  @override
  void initState() {
    super.initState();
    scores = {for (var p in widget.players) p['name']!: 0};
    _availableSeekers = List.from(widget.players);
    _currentGameItems = List.from(widget.items);
    _startNewRound();
  }

  @override
  void dispose() {
    _choosingTimer?.cancel();
    _roundTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playSound(String fileName) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      debugPrint('Error playing sound: $e');
    }
  }

  void _startNewRound() {
    _choosingTimer?.cancel();
    _roundTimer?.cancel();

    if (_availableSeekers.isEmpty) {
      _availableSeekers = List.from(widget.players);
    }
    final selectedPlayer = _availableSeekers.removeAt(_random.nextInt(_availableSeekers.length));

    // Filter out items created by the seeker
    List<GameItem> validItems = _currentGameItems.where((item) => item.author != selectedPlayer['name']).toList();
    if (validItems.isEmpty) validItems = List.from(_currentGameItems);

    GameItem chosenItem = validItems[_random.nextInt(validItems.length)];
    _currentGameItems.remove(chosenItem);

    // Replace custom item with a default item to avoid repetition and keep the game going
    if (chosenItem.author.isNotEmpty) {
      List<GameItem> allDefaultItems = gameCategories.values.expand((list) => list).toList();
      _currentGameItems.add(allDefaultItems[_random.nextInt(allDefaultItems.length)]);
    }

    setState(() {
      currentSeekerName = selectedPlayer['name']!;
      currentSeekerAvatar = selectedPlayer['avatar']!;
      currentItem = chosenItem;
      currentShot = 1;
      isChoosingPhase = true;
      isRevealPhase = false;
      _isProcessingGuess = false;
      _hasTimerStarted = false;
      _timeLeft = widget.timeLimit;
    });

    int ticks = 0;
    _choosingTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      ticks++;
      setState(() {
        if (ticks < 25) {
          var randPlayer = widget.players[_random.nextInt(widget.players.length)];
          displayName = randPlayer['name']!;
          displayAvatar = randPlayer['avatar']!;
        } else {
          displayName = currentSeekerName;
          displayAvatar = currentSeekerAvatar;
        }
      });

      if (ticks >= 30) {
        timer.cancel();
        setState(() {
          isChoosingPhase = false;
          isRevealPhase = true;
        });
      }
    });
  }

  void _startTimer() {
    _roundTimer?.cancel();
    setState(() {
      _hasTimerStarted = true;
      _timeLeft = widget.timeLimit;
    });

    _roundTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        timer.cancel();
        _handleTimeout();
      }
    });
  }

  void _handleTimeout() {
    if (_isProcessingGuess) return;
    _isProcessingGuess = true;
    _playSound('wrong.mp3');

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("انتهى الوقت! ⏰", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content: Text(
          "اللاعب $currentSeekerName لم يجب في الوقت المحدد.\nحصل على 0 نقطة.",
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _startNewRound();
            },
            child: const Text("الجولة التالية", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _handleGuess(bool isCorrect) async {
    if (_isProcessingGuess) return;
    _isProcessingGuess = true;
    _roundTimer?.cancel();

    HapticFeedback.mediumImpact();

    if (isCorrect) {
      _playSound('correct.mp3');
      int points = (currentShot == 1) ? 50 : 15;
      scores[currentSeekerName] = scores[currentSeekerName]! + points;
      _showResultDialog(isCorrect, points);
    } else {
      _playSound('wrong.mp3');
      if (currentShot == 3) {
        _showResultDialog(false, 0);
      } else {
        setState(() {
          currentShot++;
          _hasTimerStarted = false; // Reset timer for next attempt
          _timeLeft = widget.timeLimit;
        });
        _isProcessingGuess = false;
      }
    }
  }

  void _showResultDialog(bool isCorrect, int points) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          isCorrect ? "إجابة صحيحة! 🎉" : "للأسف، خسرت! ❌",
          style: TextStyle(color: isCorrect ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isCorrect) ...[
              const Text("الإجابة كانت:", style: TextStyle(fontSize: 18, color: Colors.grey)),
              Text(currentItem.emoji, style: const TextStyle(fontSize: 60)),
              Text(currentItem.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
            ],
            Text(
              isCorrect ? "اللاعب $currentSeekerName حصل على $points نقطة." : "اللاعب $currentSeekerName حصل على 0 نقطة.",
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _startNewRound();
            },
            child: const Text("الجولة التالية", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<void> _saveMatchToHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = List.from(prefs.getStringList('match_history') ?? []);
    String date = DateTime.now().toString().substring(0, 16);
    Map<String, dynamic> matchData = {"date": date, "scores": scores};
    history.add(jsonEncode(matchData));
    await prefs.setStringList('match_history', history);
  }

  void _closeParty() async {
    await _saveMatchToHistory();
    if (!mounted) return;
    var sortedScores = scores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("نتائج الحفلة 🏆", style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: sortedScores.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                title: Text(sortedScores[index].key, style: const TextStyle(fontSize: 18)),
                trailing: Text("${sortedScores[index].value} نقطة", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple, fontSize: 18)),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("خروج", style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warmCream,
      appBar: AppBar(
        title: Text(widget.categoryName),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: _closeParty,
            tooltip: "حفظ وإغلاق",
          ),
        ],
      ),
      body: Container(
        color: _warmCream,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return _centeredContent(
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight > 32 ? constraints.maxHeight - 32 : 0,
                      ),
                      child: isChoosingPhase
                          ? _buildChoosingScreen()
                          : (isRevealPhase ? _buildRevealScreen() : _buildGuessingScreen()),
                    ),
                  ),
                ),
              ),
              maxWidth: 760,
            );
          },
        ),
      ),
    );
  }

  Widget _buildChoosingScreen() {
    return Column(
      key: const ValueKey('choosing'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "جاري اختيار اللاعب...",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
        ).animate().fadeIn().slideY(begin: -1),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Text(displayAvatar, style: const TextStyle(fontSize: 80))
              .animate(onPlay: (controller) => controller.repeat())
              .shakeX(duration: 200.ms, hz: 5),
        ),
        const SizedBox(height: 20),
        Text(
          displayName,
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: _tangerineOrange),
        ).animate().fadeIn(),
      ],
    );
  }

  Widget _buildRevealScreen() {
    return Column(
      key: const ValueKey('reveal'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(currentSeekerAvatar, style: const TextStyle(fontSize: 100)).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
          child: Text(
            "اللاعب المختار:\n$currentSeekerName",
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
        ).animate().fadeIn(delay: 300.ms).slideY(begin: 1),
        const SizedBox(height: 20),
        Text(
          "يا $currentSeekerName، أغلق عينيك!\nمرر الهاتف لباقي اللاعبين لرؤية العنصر.",
          style: const TextStyle(fontSize: 18, color: Colors.black54),
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 500.ms),
        const SizedBox(height: 40),
        HoverScale(
          child: ElevatedButton(
            onPressed: () {
              playStartSound();
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => AlertDialog(
                  scrollable: true,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  title: const Text("العنصر السري هو:", textAlign: TextAlign.center),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(currentItem.emoji, style: const TextStyle(fontSize: 80)),
                      const SizedBox(height: 10),
                      Text(currentItem.name, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                    ],
                  ),
                  actions: [
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _friendlyBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            isRevealPhase = false;
                          });
                        },
                        child: const Text("إخفاء وبدء التخمين", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _tangerineOrange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text("كشف العنصر السري", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ).animate().fadeIn(delay: 700.ms).scale(begin: const Offset(0.8, 0.8)),
      ],
    );
  }

  Widget _buildGuessingScreen() {
    return Column(
      key: const ValueKey('guessing'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: !_hasTimerStarted
              ? ElevatedButton.icon(
                  key: const ValueKey('start_button'),
                  onPressed: () {
                    playStartSound();
                    _startTimer();
                  },
                  icon: const Icon(Icons.play_circle_fill, size: 30),
                  label: const Text("ابدأ الوقت", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _friendlyBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 5,
                  ),
                ).animate().fadeIn().scale()
              : Container(
                  key: const ValueKey('timer_container'),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  decoration: BoxDecoration(
                    color: _timeLeft <= 10 ? Colors.red.shade100 : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _timeLeft <= 10 ? Colors.red : Colors.grey.shade300, width: 2),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer, size: 30, color: _timeLeft <= 10 ? Colors.red : _friendlyBlue),
                      const SizedBox(width: 10),
                      Text(
                        "$_timeLeft ثانية",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _timeLeft <= 10 ? Colors.red : Colors.black87),
                      ),
                    ],
                  ),
                ).animate(target: _timeLeft <= 10 ? 1 : 0).shake(duration: 500.ms, hz: 3),
        ),
        const SizedBox(height: 30),
        const Icon(Icons.help_outline, size: 100, color: _tangerineOrange).animate().slideY(begin: -1).fadeIn(),
        const SizedBox(height: 20),
        Text(
          "دور: $currentSeekerName",
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
        ).animate().fadeIn().scale(),
        const SizedBox(height: 10),
        Text(
          "المحاولة رقم: $currentShot من 3",
          style: const TextStyle(fontSize: 22, color: Colors.black54),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 50),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => _handleGuess(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("صحيح", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 300.ms).slideX(begin: 1),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _handleGuess(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("خطأ", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 300.ms).slideX(begin: -1),
          ],
        ),
      ],
    );
  }
}

// ==========================================
// SCREEN 4: HISTORY
// ==========================================
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedHistory = prefs.getStringList('match_history');
    if (savedHistory != null) {
      setState(() {
        _history = savedHistory.map((e) => jsonDecode(e) as Map<String, dynamic>).toList().reversed.toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سجل الحفلات")),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: _centeredContent(
          _history.isEmpty
              ? const Center(child: Text("لا يوجد سجل حتى الآن", style: TextStyle(color: _ink, fontSize: 20))).animate().fadeIn()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _history.length,
                  itemBuilder: (context, index) {
                    var match = _history[index];
                    Map<String, dynamic> scores = match['scores'];
                    var sortedPlayers = scores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
                    var winner = sortedPlayers.first;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ExpansionTile(
                        shape: const Border(),
                        collapsedShape: const Border(),
                        iconColor: _ink,
                        collapsedIconColor: _ink,
                        title: Text("الفائز: ${winner.key} 🏆", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        subtitle: Text("التاريخ: ${match['date']}"),
                        children: [
                          const Divider(height: 1),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Column(
                              children: sortedPlayers.take(3).toList().asMap().entries.map((entry) {
                                int rank = entry.key;
                                var player = entry.value;
                                Color rankColor = rank == 0 ? _tangerineOrange : (rank == 1 ? _friendlyBlue : _warmCream);

                                return ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: rankColor,
                                    foregroundColor: _ink,
                                    child: Text("${rank + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                  ),
                                  title: Text(player.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  trailing: Text("${player.value} نقطة", style: const TextStyle(color: _ink, fontWeight: FontWeight.bold)),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: -1);
                  },
                ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 5: LEADERBOARD
// ==========================================
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<MapEntry<String, int>> _allTimeScores = [];

  @override
  void initState() {
    super.initState();
    _calculateAllTimeScores();
  }

  Future<void> _calculateAllTimeScores() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedHistory = prefs.getStringList('match_history');
    Map<String, int> totalScores = {};

    if (savedHistory != null) {
      for (String matchStr in savedHistory) {
        try {
          Map<String, dynamic> match = jsonDecode(matchStr);
          Map<String, dynamic> scores = match['scores'];
          scores.forEach((player, score) {
            totalScores[player] = (totalScores[player] ?? 0) + (score as int);
          });
        } catch (e) {
          debugPrint("Error parsing match history: $e");
        }
      }
    }

    setState(() {
      _allTimeScores = totalScores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أفضل اللاعبين 🏆")),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: _centeredContent(
          _allTimeScores.isEmpty
              ? const Center(child: Text("لم يتم لعب أي حفلة بعد", style: TextStyle(color: _ink, fontSize: 20))).animate().fadeIn()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _allTimeScores.length,
                  itemBuilder: (context, index) {
                    var player = _allTimeScores[index];
                    String avatar = avatars[player.key.length % avatars.length];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: index == 0 ? _tangerineOrange : _warmCream,
                          child: Text(avatar, style: const TextStyle(fontSize: 24)),
                        ),
                        title: Text("${index + 1}. ${player.key}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        trailing: Text("${player.value} نقطة", style: const TextStyle(color: _ink, fontWeight: FontWeight.bold, fontSize: 18)),
                      ),
                    ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 1, curve: Curves.easeOutCubic);
                  },
                ),
        ),
      ),
    );
  }
}

// ==========================================
// SCREEN 6: ABOUT (EASTER EGG)
// ==========================================
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("عن اللعبة"), centerTitle: true),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: _centeredContent(
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text("🤔", style: TextStyle(fontSize: 80)).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
                          const SizedBox(height: 10),
                          const Text("خمّنها", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: _ink)),
                          const Text("الإصدار 1.0.0", style: TextStyle(fontSize: 16, color: _ink)),
                          const SizedBox(height: 40),
                          Card(
                            elevation: 8,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                children: [
                                  const CircleAvatar(
                                    radius: 50,
                                    backgroundImage: AssetImage('assets/my_pic.png'),
                                  ),
                                  const SizedBox(height: 15),
                                  const Text("المطور", style: TextStyle(fontSize: 16, color: _ink)),
                                  const SizedBox(height: 5),
                                  const Text("DonPadrino", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _tangerineOrange)),
                                  const SizedBox(height: 20),
                                  const Divider(),
                                  const SizedBox(height: 10),
                                  const Text("FOLLOW ME ON GITHUB 😄", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _ink)),
                                  const SizedBox(height: 15),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Tooltip(
                                        message: "GitHub",
                                        child: InkWell(
                                          onTap: () async {
                                            final url = Uri.parse('https://github.com/DonCarlito15');
                                            try {
                                              if (await canLaunchUrl(url)) {
                                                await launchUrl(url, mode: LaunchMode.externalApplication);
                                              }
                                            } catch (e) {
                                              debugPrint('Error launching URL: $e');
                                            }
                                          },
                                          borderRadius: BorderRadius.circular(50),
                                          child: Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: const BoxDecoration(color: _warmCream, shape: BoxShape.circle),
                                            child: const FaIcon(FontAwesomeIcons.github, color: Color.fromARGB(255, 10, 56, 129)),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                    maxWidth: 520,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}