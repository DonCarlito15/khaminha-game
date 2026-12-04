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
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // NEW: Needed to open links

const Color _warmCream = Color(0xFFFCF8F2);
const Color _friendlyBlue = Color(0xFF4A90E2);
const Color _tangerineOrange = Color(0xFFFF7B54);
const Color _ink = Color(0xFF1F2937);

// Global AudioPlayer for UI sounds
final AudioPlayer _uiAudioPlayer = AudioPlayer(playerId: 'ui_click');


Future<void> playVictorySound() async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/victory.mp3'));
  } catch (e) {
    debugPrint("Error playing victory sound: $e");
  }
}

Future<void> playClickSound() async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/click.mp3'));
  } catch (e) {
    debugPrint("Error playing click sound: $e");
  }
}

Future<void> playDeleteSound() async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/delete.mp3'));
  } catch (e) {
    debugPrint("Error playing delete sound: $e");
  }
}



Future<void> playClick2Sound() async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/click2.mp3'));
  } catch (e) {
    debugPrint("Error playing click2 sound: $e");
  }
}

Future<void> playAboutkSound() async {
  try {
    await _uiAudioPlayer.stop();
    await _uiAudioPlayer.play(AssetSource('sounds/about.mp3'));
  } catch (e) {
    debugPrint("Error playing about sound: $e");
  }
}

void main() {
  runApp(const PartyGameApp());
}

class GameItem {
  final String name;
  final String emoji;
  const GameItem(this.name, this.emoji);
}

const Map<String, List<GameItem>> gameCategories = {
  "فواكه 🍎": [
    GameItem("تفاحة", "🍎"),
    GameItem("موز", "🍌"),
    GameItem("برتقال", "🍊"),
    GameItem("عنب", "🍇"),
    GameItem("فراولة", "🍓"),
    GameItem("بطيخ", "🍉"),
    GameItem("كيوي", "🥝"),
    GameItem("مانجو", "🥭"),
    GameItem("خوخ", "🍑"),
    GameItem("أناناس", "🍍"),
    GameItem("ليمون", "🍋"),
    GameItem("كرز", "🍒"),
    GameItem("إجاص", "🍐"),
    GameItem("جوز الهند", "🥥"),
    GameItem("طماطم", "🍅"),
    GameItem("باذنجان", "🍆"),
    GameItem("شمام", "🍈"),
    GameItem("أفوكادو", "🥑"),
    GameItem("توت أزرق", "🫐"),
    GameItem("فلفل حار", "🌶️"),
    GameItem("ذرة", "🌽"),
    GameItem("جزر", "🥕"),
    GameItem("بطاطس", "🥔"),
    GameItem("بصل", "🧅"),
    GameItem("ثوم", "🧄"),
    GameItem("خيار", "🥒"),
    GameItem("خس", "🥬"),
    GameItem("بروكلي", "🥦"),
    GameItem("فطر", "🍄"),
    GameItem("فول سوداني", "🥜"),
    GameItem("كستناء", "🌰"),
    GameItem("خبز", "🍞"),
    GameItem("كرواسون", "🥐"),
    GameItem("بقلاوة", "🥮"),
    GameItem("كيك", "🎂"),
    GameItem("كعكة", "🧁"),
    GameItem("شوكولاتة", "🍫"),
    GameItem("حلوى", "🍬"),
    GameItem("مصاصة", "🍭"),
    GameItem("عسل", "🍯"),
    GameItem("آيس كريم", "🍦"),
    GameItem("دونات", "🍩"),
    GameItem("كوكيز", "🍪"),
    GameItem("فشار", "🍿"),
    GameItem("جبن", "🧀"),
    GameItem("بيض", "🥚"),
    GameItem("حليب", "🥛"),
    GameItem("عصير", "🧃"),
    GameItem("شاي", "🍵"),
    GameItem("قهوة", "☕"),
    GameItem("ماء", "💧"),
    GameItem("ليموناضة", "🍹"),
    GameItem("كولا", "🥤"),
    GameItem("أرز", "🍚"),
    GameItem("مكرونة", "🍝"),
    GameItem("بيتزا", "🍕"),
    GameItem("برجر", "🍔"),
    GameItem("بطاطس مقلية", "🍟"),
    GameItem("ساندويتش", "🥪"),
    GameItem("تاكو", "🌮"),
    GameItem("سوشي", "🍣"),
    GameItem("دجاج مشوي", "🍗"),
    GameItem("لحم", "🥩"),
    GameItem("سمك", "🐟"),
    GameItem("جمبري", "🍤"),
    GameItem("كرات اللحم", "🍡"),
    GameItem("سلطة", "🥗"),
    GameItem("شوربة", "🥣"),
    GameItem("زيت", "🫒"),
    GameItem("ملح", "🧂"),
    GameItem("فلفل أسود", "🥄"),
    GameItem("سكر", "🍬"),
    GameItem("دقيق", "🌾"),
    GameItem("شوفان", "🥣"),
    GameItem("بندق", "🌰"),
    GameItem("لوز", "🌰"),
    GameItem("فستق", "🌰"),
    GameItem("كاجو", "🌰"),
    GameItem("زبيب", "🍇"),
    GameItem("تمر", "🌴"),
    GameItem("تين", "🍈"),
  ],
  "حيوانات 🦁": [
    GameItem("أسد", "🦁"),
    GameItem("نمر", "🐯"),
    GameItem("دب", "🐻"),
    GameItem("قطة", "🐱"),
    GameItem("كلب", "🐶"),
    GameItem("فأر", "🐭"),
    GameItem("أرنب", "🐰"),
    GameItem("ثعلب", "🦊"),
    GameItem("باندا", "🐼"),
    GameItem("كوالا", "🐨"),
    GameItem("قرد", "🐵"),
    GameItem("دجاجة", "🐔"),
    GameItem("بطة", "🦆"),
    GameItem("بومة", "🦉"),
    GameItem("خفاش", "🦇"),
    GameItem("ذئب", "🐺"),
    GameItem("خنزير", "🐷"),
    GameItem("ضفدع", "🐸"),
    GameItem("فهد", "🐆"),
    GameItem("حمار وحشي", "🦓"),
    GameItem("زرافة", "🦒"),
    GameItem("فيل", "🐘"),
    GameItem("وحيد القرن", "🦏"),
    GameItem("جمل", "🐪"),
    GameItem("حصان", "🐴"),
    GameItem("ثور", "🐮"),
    GameItem("خروف", "🐑"),
    GameItem("ماعز", "🐐"),
    GameItem("غزال", "🦌"),
    GameItem("فقمة", "🦭"),
    GameItem("سمكة", "🐟"),
    GameItem("حوت", "🐳"),
    GameItem("دلفين", "🐬"),
    GameItem("قرش", "🦈"),
    GameItem("أخطبوط", "🐙"),
    GameItem("سلحفاة", "🐢"),
    GameItem("ثعبان", "🐍"),
    GameItem("تمساح", "🐊"),
    GameItem("ديناصور", "🦖"),
    GameItem("عقرب", "🦂"),
    GameItem("فراشة", "🦋"),
    GameItem("نحلة", "🐝"),
    GameItem("نملة", "🐜"),
    GameItem("عنكبوت", "🕷️"),
    GameItem("جندب", "🦗"),
    GameItem("صرصور", "🪳"),
    GameItem("حلزون", "🐌"),
    GameItem("دودة", "🐛"),
    GameItem("ديك", "🐓"),
    GameItem("بجعة", "🦢"),
    GameItem("طاووس", "🦚"),
    GameItem("ببغاء", "🦜"),
    GameItem("نعامة", "🦤"),
    GameItem("نسر", "🦅"),
    GameItem("حمامة", "🕊️"),
    GameItem("عصفور", "🐦"),
    GameItem("بطريق", "🐧"),
    GameItem("كنغر", "🦘"),
    GameItem("كسلان", "🦥"),
    GameItem("قنفذ", "🦔"),
    GameItem("سنجاب", "🐿️"),
    GameItem("قضاعة", "🦦"),
    GameItem("ظربان", "🦨"),
    GameItem("غوريلا", "🦍"),
    GameItem("جمل ذو سنامين", "🐫"),
    GameItem("لاما", "🦙"),
    GameItem("حصان سباق", "🏇"),
    GameItem("كلب بوليسي", "🐕‍🦺"),
    GameItem("قط اسكتلندي", "🐈"),
    GameItem("دب قطبي", "🐻‍❄️"),
    GameItem("دودة قز", "🐛"),
    GameItem("يعسوب", "🪰"),
    GameItem("بعوضة", "🦟"),
    GameItem("عناكب", "🕸️"),
    GameItem("خنفساء", "🪲"),
    GameItem("حمار", "🫏"),
    GameItem("ديك رومي", "🦃"),
    GameItem("أوزة", "🦆"),
  ],
  "أغراض 🎒": [
    GameItem("قلم", "🖊️"),
    GameItem("كتاب", "📚"),
    GameItem("هاتف", "📱"),
    GameItem("ساعة", "⌚"),
    GameItem("نظارة", "👓"),
    GameItem("مفتاح", "🔑"),
    GameItem("مقص", "✂️"),
    GameItem("حقيبة", "🎒"),
    GameItem("حاسوب", "💻"),
    GameItem("كاميرا", "📷"),
    GameItem("تلفاز", "📺"),
    GameItem("راديو", "📻"),
    GameItem("مصباح", "💡"),
    GameItem("شمعة", "🕯️"),
    GameItem("كرسي", "🪑"),
    GameItem("طاولة", "🛋️"),
    GameItem("سرير", "🛏️"),
    GameItem("باب", "🚪"),
    GameItem("نافذة", "🪟"),
    GameItem("سلم", "🪜"),
    GameItem("مطرقة", "🔨"),
    GameItem("مفتاح ربط", "🔧"),
    GameItem("مفك", "🪛"),
    GameItem("مسامير", "🔩"),
    GameItem("سلسلة", "⛓️"),
    GameItem("قفل", "🔒"),
    GameItem("صندوق", "📦"),
    GameItem("رسالة", "✉️"),
    GameItem("ملعقة", "🥄"),
    GameItem("شوكة", "🍴"),
    GameItem("سكين", "🔪"),
    GameItem("صحن", "🍽️"),
    GameItem("كوب", "🥤"),
    GameItem("إبريق", "🫖"),
    GameItem("مقلاة", "🍳"),
    GameItem("وعاء", "🥣"),
    GameItem("مقشة", "🧹"),
    GameItem("سلة مهملات", "🗑️"),
    GameItem("دلو", "🪣"),
    GameItem("صابون", "🧼"),
    GameItem("فرشاة أسنان", "🪥"),
    GameItem("مناديل", "🧻"),
    GameItem("مرآة", "🪞"),
    GameItem("مشط", "💈"),
    GameItem("مظلة", "☂️"),
    GameItem("حزام", "🧥"),
    GameItem("قبعة", "🧢"),
    GameItem("حذاء", "👟"),
    GameItem("قفاز", "🧤"),
    GameItem("جوارب", "🧦"),
    GameItem("تيشيرت", "👕"),
    GameItem("بنطال", "👖"),
    GameItem("فستان", "👗"),
    GameItem("خاتم", "💍"),
    GameItem("عقد", "📿"),
    GameItem("تاج", "👑"),
    GameItem("محفظة", "👛"),
    GameItem("نقود", "💵"),
    GameItem("بطاقة بنكية", "💳"),
    GameItem("خريطة", "🗺️"),
    GameItem("بوصلة", "🧭"),
    GameItem("حبل", "🪢"),
    GameItem("ساعة رملية", "⏳"),
    GameItem("منبه", "⏰"),
    GameItem("بطارية", "🔋"),
    GameItem("شاحن", "🔌"),
    GameItem("مروحة", "🪭"),
    GameItem("مكيف", "❄️"),
    GameItem("حاسوب محمول", "💻"),
    GameItem("ماوس", "🖱️"),
    GameItem("لوحة مفاتيح", "⌨️"),
    GameItem("طابعة", "🖨️"),
    GameItem("سماعة", "🎧"),
    GameItem("ميكروفون", "🎤"),
    GameItem("جيتار", "🎸"),
    GameItem("بيانو", "🎹"),
    GameItem("طبل", "🥁"),
    GameItem("بوق", "🎺"),
    GameItem("كرة قدم", "⚽"),
    GameItem("كرة سلة", "🏀"),
    GameItem("تنس", "🎾"),
    GameItem("طائرة ورقية", "🪁"),
    GameItem("دمية", "🧸"),
  ],
  "أماكن 🏥": [
    GameItem("مدرسة", "🏫"),
    GameItem("مستشفى", "🏥"),
    GameItem("حديقة", "🏞️"),
    GameItem("مطعم", "🍽️"),
    GameItem("مطار", "✈️"),
    GameItem("شاطئ", "🏖️"),
    GameItem("مقهى", "☕"),
    GameItem("ملعب", "🏟️"),
    GameItem("بيت", "🏠"),
    GameItem("مسجد", "🕌"),
    GameItem("كنيسة", "⛪"),
    GameItem("معبد", "🛕"),
    GameItem("بنك", "🏦"),
    GameItem("متحف", "🏛️"),
    GameItem("مكتبة", "📚"),
    GameItem("سوق", "🛒"),
    GameItem("محطة قطار", "🚉"),
    GameItem("جسر", "🌉"),
    GameItem("ناطحة سحاب", "🏙️"),
    GameItem("قلعة", "🏰"),
    GameItem("برج إيفل", "🗼"),
    GameItem("فندق", "🏨"),
    GameItem("مدينة ملاهي", "🎡"),
    GameItem("حديقة حيوانات", "🦁"),
    GameItem("سينما", "🎬"),
    GameItem("صالة رياضية", "🏋️"),
    GameItem("مسبح", "🏊"),
    GameItem("صحراء", "🏜️"),
    GameItem("جبل", "⛰️"),
    GameItem("كهف", "🕳️"),
    GameItem("غابة", "🌲"),
    GameItem("نهر", "🏞️"),
    GameItem("بحر", "🌊"),
    GameItem("جزيرة", "🏝️"),
    GameItem("بركان", "🌋"),
    GameItem("محطة فضاء", "🚀"),
    GameItem("مزرعة", "🚜"),
    GameItem("مصنع", "🏭"),
    GameItem("ميناء", "⚓"),
    GameItem("مخبز", "🥐"),
    GameItem("صيدلية", "💊"),
    GameItem("مركز شرطة", "🚓"),
    GameItem("محطة إطفاء", "🚒"),
    GameItem("مبنى", "🏢"),
    GameItem("منزل ريفي", "🏡"),
    GameItem("خيمة", "⛺"),
    GameItem("محطة وقود", "⛽"),
    GameItem("موقف سيارات", "🅿️"),
    GameItem("مدينة ألعاب", "🎢"),
    GameItem("محمية طبيعية", "🦌"),
    GameItem("برج", "🏗️"),
    GameItem("كوبري", "🌉"),
    GameItem("محطة حافلات", "🚏"),
    GameItem("مترو", "🚇"),
    GameItem("ميناء طائرات", "🚁"),
    GameItem("مكتبة عامة", "🏛️"),
    GameItem("متحف فنون", "🖼️"),
    GameItem("ملعب جولف", "⛳"),
    GameItem("ملعب تنس", "🎾"),
    GameItem("مضمار سباق", "🏎️"),
    GameItem("حلبة ملاكمة", "🥊"),
    GameItem("ساحة", "🏙️"),
    GameItem("شقة", "🏢"),
    GameItem("قصر", "🏰"),
    GameItem("مخيم", "🏕️"),
    GameItem("كازينو", "🎰"),
    GameItem("حانة", "🍻"),
    GameItem("مطعم وجبات سريعة", "🍔"),
    GameItem("مخيم جبلي", "🏔️"),
    GameItem("واحة", "🌴"),
    GameItem("شلال", "🏞️"),
    GameItem("نافورة", "⛲"),
    GameItem("مزرعة حيوانات", "🐄"),
    GameItem("حقل", "🌾"),
    GameItem("بستان", "🍎"),
    GameItem("مغارة", "🦇"),
    GameItem("جزيرة مهجورة", "🏝️"),
    GameItem("مسبح أولمبي", "🏊"),
  ],
};

const List<String> avatars = [
  "🦊",
  "🐼",
  "🦁",
  "🐯",
  "🐸",
  "🐵",
  "🐧",
  "🦉",
  "🐺",
  "🐱",
  "🐶",
  "🦄",
];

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
          foregroundColor: _ink,
        ),
        cardColor: _friendlyBlue,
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
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // EASTER EGG: Tapping this emoji opens the About page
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
                        child: const Text("🤔", style: TextStyle(fontSize: 80))
                            .animate()
                            .scale(duration: 800.ms, curve: Curves.bounceOut),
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
                      const SizedBox(height: 50),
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
                      const SizedBox(height: 20),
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
                      const SizedBox(height: 20),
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
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 30.0, left: 20.0, right: 20.0),
                child: Text(
                  "لَا تَدَعِ اللَّعِبَ يُلْهِيكَ عَنِ الصَّلَاةِ.",
                  style: TextStyle(
                    fontSize: 16,
                    color: _ink,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ).animate().fadeIn(delay: 800.ms),
            ],
          ),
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
      width: 250,
      height: 60,
      child:
          ElevatedButton.icon(
                onPressed: () {
                  playClickSound(); // <-- Add the sound here
                  onTap(); // <-- Then do the navigation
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
              )
              .animate()
              .fadeIn(delay: delay)
              .slideY(begin: 1, curve: Curves.easeOutCubic),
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
      });
      _savePlayers();
      playClick2Sound();
    }
  }

  void _removePlayer(int index) {
    setState(() {
      _players.removeAt(index);
      _savePlayers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إعداد اللاعبين'),
        centerTitle: true,
        backgroundColor: _friendlyBlue,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: SafeArea(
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
                          fillColor: _warmCream,
                          hintText: 'اسم اللاعب',
                          hintStyle: TextStyle(
                            color: _ink.withValues(alpha: 0.6),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: const Icon(Icons.person, color: _ink),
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
                          foregroundColor: _ink,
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
                const SizedBox(height: 20),
                Expanded(
                  child: _players.isEmpty
                      ? const Center(
                          child: Text(
                            'أضف لاعبين للبدء',
                            style: TextStyle(fontSize: 18, color: _ink),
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
                                      backgroundColor: _warmCream,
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
                                      icon: const Icon(
                                        Icons.delete,
                                        color: _tangerineOrange,
                                      ),
                                      onPressed: () {
                                        playDeleteSound();
                                        _removePlayer(index);
                                      },
                                    ),
                                  ),
                                )
                                .animate()
                                .fadeIn(delay: (index * 100).ms)
                                .slideX(begin: 1, curve: Curves.easeOutCubic);
                          },
                        ),
                ),
                HoverScale(
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed:
          
                       _players.length < 2
                          ? null
                          : () {
                            playClickSound();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CategoryScreen(players: _players),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _tangerineOrange,
                        foregroundColor: _ink,
                        disabledBackgroundColor: _friendlyBlue.withValues(
                          alpha: 0.35,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'التالي: اختيار الفئة',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        
                        ),
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 1),
              ],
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
  const CategoryScreen({super.key, required this.players});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("اختر الفئة"), centerTitle: true),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // CUSTOM CATEGORY CARD
            HoverScale(
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: BorderSide(color: _tangerineOrange, width: 2),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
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
                        builder: (context) =>
                            CustomCategoryScreen(players: players),
                      ),
                    );
                  },
                ),
              ),
            ).animate().fadeIn().scale(
              begin: const Offset(0.8, 0.8),
              curve: Curves.easeOutBack,
            ),

            // DEFAULT CATEGORIES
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
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        title: Text(
                          category,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          color: _ink,
                        ),
                        onTap: () {
                          playClick2Sound();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => GameScreen(
                                players: players,
                                categoryName: category,
                                items: gameCategories[category]!,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(delay: ((index + 1) * 150).ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    curve: Curves.easeOutBack,
                  );
            }),
          ],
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
  const CustomCategoryScreen({super.key, required this.players});

  @override
  State<CustomCategoryScreen> createState() => _CustomCategoryScreenState();
}

class _CustomCategoryScreenState extends State<CustomCategoryScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emojiController = TextEditingController(
    text: "🎯",
  );
  List<GameItem> _customItems = [];

  // Animation variables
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
        _customItems = decoded
            .map((e) => GameItem(e['name'], e['emoji']))
            .toList();
      });
    }
  }

  Future<void> _saveCustomItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Map<String, String>> data = _customItems
        .map((e) => {"name": e.name, "emoji": e.emoji})
        .toList();
    await prefs.setString('custom_items', jsonEncode(data));
  }

  void _addItem() {
    final name = _nameController.text.trim();
    final emoji = _emojiController.text.trim();

    if (name.isNotEmpty && !_customItems.any((item) => item.name == name)) {
      String finalEmoji = emoji.isNotEmpty ? emoji : "🥒";

      setState(() {
        _customItems.add(GameItem(name, finalEmoji));
        _nameController.clear();
        _emojiController.text = "🥒";

        // Trigger Animation
        _lastAddedEmoji = finalEmoji;
        _showAddAnimation = true;
      });

      _saveCustomItems();
      playClickSound(); // Add your click sound

      // Turn off the animation after it finishes
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          setState(() {
            _showAddAnimation = false;
          });
        }
      });
    }
  }

  void _undoLastItem() {
    if (_customItems.isNotEmpty) {
      setState(() {
        _customItems.removeLast();
        _saveCustomItems();
      });
      playClickSound();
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
            child: const Text("مسح", style: TextStyle(color: _tangerineOrange)),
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
        backgroundColor: _friendlyBlue,
        elevation: 0,
        actions: [
          // Clear all button
          IconButton(
            icon: const Icon(Icons.delete_sweep, color: _tangerineOrange),
            onPressed: _customItems.isEmpty ? null : _clearAllItems,
            tooltip: "مسح كل العناصر",
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: SafeArea(
          child: SingleChildScrollView(
            // <-- 1. ADD THIS
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // INPUT SECTION
                  Row(
                    children: [
                      SizedBox(
                        width: 70,
                        child: TextField(
                          controller: _emojiController,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: _warmCream,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: _warmCream,
                            hintText: 'اسم العنصر',
                            hintStyle: TextStyle(
                              color: _ink.withValues(alpha: 0.6),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onSubmitted: (_) => _addItem(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      HoverScale(
                        child: ElevatedButton(
                          onPressed: _addItem,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _tangerineOrange,
                            foregroundColor: _ink,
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "💡 مرر الهاتف لكل لاعب ليضيف عنصره بسرية تامة.",
                    style: TextStyle(
                      color: _ink,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // MYSTERY BOX ANIMATION SECTION
                  SizedBox(
                    // <-- 2. CHANGED FROM Expanded TO SizedBox
                    height: 400, // Give it a fixed height
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Flying Emoji Animation
                        SizedBox(
                          height: 80,
                          child: _showAddAnimation
                              ? Text(
                                      _lastAddedEmoji,
                                      style: const TextStyle(fontSize: 50),
                                    )
                                    .animate()
                                    .scale(
                                      duration: 300.ms,
                                      curve: Curves.easeOutBack,
                                    )
                                    .slideY(
                                      begin: 0,
                                      end: 1.5,
                                      duration: 500.ms,
                                      delay: 300.ms,
                                    )
                                    .fadeOut(delay: 700.ms)
                              : const SizedBox(),
                        ),

                        // The Box
                        Container(
                          padding: const EdgeInsets.all(40),
                          decoration: BoxDecoration(
                            color: _friendlyBlue.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: _tangerineOrange,
                              width: 4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _ink.withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child:
                              const Text("📦", style: TextStyle(fontSize: 80))
                                  .animate(target: _showAddAnimation ? 1 : 0)
                                  .shake(duration: 400.ms, hz: 3),
                        ),

                        const SizedBox(height: 30),

                        // Counter and Undo Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_customItems.isNotEmpty)
                              IconButton(
                                onPressed: _undoLastItem,
                                icon: const Icon(
                                  Icons.undo,
                                  color: _tangerineOrange,
                                ),
                                tooltip: "حذف آخر عنصر",
                              )
                            else
                              const SizedBox(width: 48),

                            const SizedBox(width: 10),

                            Text(
                                  "العناصر المضافة: ${_customItems.length}",
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: _tangerineOrange,
                                  ),
                                )
                                .animate(target: _showAddAnimation ? 1 : 0)
                                .scale(duration: 300.ms),

                            const SizedBox(width: 48),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // START BUTTON
                  HoverScale(
                    child: SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _customItems.length < 2
                            ? null
                            : () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => GameScreen(
                                      players: widget.players,
                                      categoryName: "مخصصة ✍️",
                                      items: _customItems,
                                    ),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _tangerineOrange,
                          foregroundColor: _ink,
                          disabledBackgroundColor: _friendlyBlue.withValues(
                            alpha: 0.35,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          'ابدأ اللعب (${_customItems.length} عناصر)',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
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
// SCREEN 3: THE GAME
// ==========================================
class GameScreen extends StatefulWidget {
  final List<Map<String, String>> players;
  final String categoryName;
  final List<GameItem> items;

  const GameScreen({
    super.key,
    required this.players,
    required this.categoryName,
    required this.items,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random _random = Random();
  final AudioPlayer _audioPlayer = AudioPlayer();

  late Map<String, int> scores;

  bool isChoosingPhase = true;
  bool isRevealPhase = false;
  bool _isProcessingGuess = false;

  String currentSeekerName = "";
  String currentSeekerAvatar = "";
  GameItem currentItem = const GameItem("", "");
  int currentShot = 1;

  Timer? _choosingTimer;
  String displayName = "";
  String displayAvatar = "🎲";

  @override
  void initState() {
    super.initState();
    scores = {for (var p in widget.players) p['name']!: 0};
    _startNewRound();
  }

  @override
  void dispose() {
    _choosingTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playSound(String fileName) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      debugPrint('تعذر تشغيل الصوت: $e');
    }
  }

  void _startNewRound() {
    _choosingTimer?.cancel();

    final selectedPlayer =
        widget.players[_random.nextInt(widget.players.length)];

    setState(() {
      currentSeekerName = selectedPlayer['name']!;
      currentSeekerAvatar = selectedPlayer['avatar']!;
      currentItem = widget.items[_random.nextInt(widget.items.length)];
      currentShot = 1;
      isChoosingPhase = true;
      isRevealPhase = false;
      _isProcessingGuess = false;
    });

    int ticks = 0;
    _choosingTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      ticks++;
      setState(() {
        if (ticks < 25) {
          var randPlayer =
              widget.players[_random.nextInt(widget.players.length)];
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

  void _handleGuess(bool isCorrect) async {
    if (_isProcessingGuess) return;
    _isProcessingGuess = true;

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
          style: TextStyle(
            color: isCorrect ? _friendlyBlue : _tangerineOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isCorrect) ...[
              const Text(
                "الإجابة كانت:",
                style: TextStyle(fontSize: 18, color: _ink),
              ),
              Text(currentItem.emoji, style: const TextStyle(fontSize: 60)),
              Text(
                currentItem.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
            ],
            Text(
              isCorrect
                  ? "اللاعب $currentSeekerName حصل على $points نقطة."
                  : "اللاعب $currentSeekerName حصل على 0 نقطة.",
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              playClick2Sound();
              Navigator.pop(context);
              _startNewRound();
            },
            child: const Text(
              "الجولة التالية",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveMatchToHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = List.from(
      prefs.getStringList('match_history') ?? [],
    );
    String date = DateTime.now().toString().substring(0, 16);
    Map<String, dynamic> matchData = {"date": date, "scores": scores};
    history.add(jsonEncode(matchData));
    await prefs.setStringList('match_history', history);
  }

  void _closeParty() async {
    await _saveMatchToHistory();
    if (!mounted) return;

    var sortedScores = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "نتائج الحفلة 🏆",
          style: TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: sortedScores.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text(
                  "${index + 1}. ",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                title: Text(
                  sortedScores[index].key,
                  style: const TextStyle(fontSize: 18),
                ),
                trailing: Text(
                  "${sortedScores[index].value} نقطة",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _ink,
                    fontSize: 18,
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              playClick2Sound();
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
      appBar: AppBar(
        title: Text(widget.categoryName),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: _tangerineOrange),
            onPressed: () {
              playVictorySound();
              _closeParty();
            },
            tooltip: "حفظ وإغلاق",
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(color: _warmCream),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: isChoosingPhase
                ? _buildChoosingScreen()
                : (isRevealPhase
                      ? _buildRevealScreen()
                      : _buildGuessingScreen()),
          ),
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
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _ink,
          ),
        ).animate().fadeIn().slideY(begin: -1),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: _friendlyBlue.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Text(displayAvatar, style: const TextStyle(fontSize: 80))
              .animate(onPlay: (controller) => controller.repeat())
              .shakeX(duration: 200.ms, hz: 5),
        ),
        const SizedBox(height: 20),
        Text(
          displayName,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: _tangerineOrange,
          ),
        ).animate().fadeIn(),
      ],
    );
  }

  Widget _buildRevealScreen() {
    return Column(
      key: const ValueKey('reveal'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          currentSeekerAvatar,
          style: const TextStyle(fontSize: 100),
        ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
        const SizedBox(height: 10),

        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: _friendlyBlue.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            "اللاعب المختار:\n$currentSeekerName",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: _ink,
            ),
            textAlign: TextAlign.center,
          ),
        ).animate().fadeIn(delay: 300.ms).slideY(begin: 1),

        const SizedBox(height: 20),
        Text(
          "يا $currentSeekerName، أغلق عينيك!\nمرر الهاتف لباقي اللاعبين لرؤية العنصر.",
          style: const TextStyle(fontSize: 18, color: _ink),
          textAlign: TextAlign.center,
        ).animate().fadeIn(delay: 500.ms),

        const SizedBox(height: 40),
        HoverScale(
          child: ElevatedButton(
            onPressed: () {
              playClick2Sound();
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: const Text(
                    "العنصر السري هو:",
                    textAlign: TextAlign.center,
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentItem.emoji,
                        style: const TextStyle(fontSize: 80),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        currentItem.name,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: _ink,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _friendlyBlue,
                          foregroundColor: _ink,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            isRevealPhase = false;
                          });
                        },
                        child: const Text(
                          "إخفاء وبدء التخمين",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _tangerineOrange,
              foregroundColor: _ink,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            child: const Text(
              "كشف العنصر السري",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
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
        const Icon(
          Icons.help_outline,
          size: 100,
          color: _tangerineOrange,
        ).animate().slideY(begin: -1).fadeIn(),
        const SizedBox(height: 20),
        Text(
          "دور: $currentSeekerName",
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: _ink,
          ),
        ).animate().fadeIn().scale(),
        const SizedBox(height: 10),
        Text(
          "المحاولة رقم: $currentShot من 3",
          style: const TextStyle(fontSize: 22, color: _ink),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => _handleGuess(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: _friendlyBlue,
                foregroundColor: _ink,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "صحيح",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ).animate().fadeIn(delay: 300.ms).slideX(begin: 1),

            ElevatedButton(
              onPressed: () => _handleGuess(false),
              style: ElevatedButton.styleFrom(
                backgroundColor: _tangerineOrange,
                foregroundColor: _ink,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "خطأ",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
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
        _history = savedHistory
            .map((e) => jsonDecode(e) as Map<String, dynamic>)
            .toList()
            .reversed
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سجل الحفلات")),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: _history.isEmpty
            ? const Center(
                child: Text(
                  "لا يوجد سجل حتى الآن",
                  style: TextStyle(color: _ink, fontSize: 20),
                ),
              ).animate().fadeIn()
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  var match = _history[index];
                  Map<String, dynamic> scores = match['scores'];

                  // Sort the players by highest score
                  var sortedPlayers = scores.entries.toList()
                    ..sort((a, b) => b.value.compareTo(a.value));
                  var winner = sortedPlayers.first;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ExpansionTile(
                      shape:
                          const Border(), // Removes the ugly line when expanded
                      collapsedShape: const Border(),
                      iconColor: _ink,
                      collapsedIconColor: _ink,
                      title: Text(
                        "الفائز: ${winner.key} 🏆",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text("التاريخ: ${match['date']}"),

                      // THIS IS THE DROPDOWN BOX
                      children: [
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Column(
                            children: sortedPlayers
                                .take(3)
                                .toList()
                                .asMap()
                                .entries
                                .map((entry) {
                                  int rank = entry.key; // 0, 1, or 2
                                  var player = entry.value;

                                  Color rankColor = rank == 0
                                      ? _tangerineOrange
                                      : (rank == 1
                                            ? _friendlyBlue
                                            : _warmCream);

                                  return ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: rankColor,
                                      foregroundColor: _ink,
                                      child: Text(
                                        "${rank + 1}",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      player.key,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    trailing: Text(
                                      "${player.value} نقطة",
                                      style: const TextStyle(
                                        color: _ink,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                })
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: -1);
                },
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
      _allTimeScores = totalScores.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أفضل اللاعبين 🏆")),
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: _allTimeScores.isEmpty
            ? const Center(
                child: Text(
                  "لم يتم لعب أي حفلة بعد",
                  style: TextStyle(color: _ink, fontSize: 20),
                ),
              ).animate().fadeIn()
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _allTimeScores.length,
                itemBuilder: (context, index) {
                  var player = _allTimeScores[index];
                  String avatar = avatars[player.key.length % avatars.length];

                  return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: index == 0
                                ? _tangerineOrange
                                : _warmCream,
                            child: Text(
                              avatar,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                          title: Text(
                            "${index + 1}. ${player.key}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          trailing: Text(
                            "${player.value} نقطة",
                            style: const TextStyle(
                              color: _ink,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: (index * 100).ms)
                      .slideX(begin: 1, curve: Curves.easeOutCubic);
                },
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
      appBar: AppBar(
        title: const Text("عن اللعبة"),
        centerTitle: true,
        backgroundColor: _friendlyBlue,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(color: _warmCream),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("🤔", style: TextStyle(fontSize: 80))
                      .animate()
                      .scale(duration: 600.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 10),
                  const Text(
                    "خمّنها",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: _ink,
                    ),
                  ),
                  const Text(
                    "الإصدار 1.0.0",
                    style: TextStyle(fontSize: 16, color: _ink),
                  ),
                  const SizedBox(height: 40),

                  // Developer Info Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50, // Size of the picture
                            backgroundImage: AssetImage('assets/my_pic.png'),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            "المطور",
                            style: TextStyle(fontSize: 16, color: _ink),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "أيمن ملاح", // <--- Change this later
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Divider(),
                          const SizedBox(height: 10),
                          const Text(
                            "FOLLOW ME ON GITHUB 😄",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(height: 15),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildSocialButton(
                                FontAwesomeIcons.github,
                                "GitHub",
                                () async {
                                  final url = Uri.parse(
                                    'https://github.com/DonCarlito15',
                                  );
                                  try {
                                    // Force the link to open in an external app (like Chrome)
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(
                                        url,
                                        mode: LaunchMode.externalApplication,
                                      );
                                    }
                                  } catch (e) {
                                    // If the channel fails, this prevents the app from crashing
                                    debugPrint('Error launching URL: $e');
                                  }
                                },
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
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(
    FaIconData icon,
    String tooltip,
    VoidCallback onTap,
  ) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: _warmCream, shape: BoxShape.circle),
          // CHANGE Icon TO FaIcon HERE
          child: FaIcon(icon, color: _tangerineOrange),
        ),
      ),
    );
  }
}
