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
    GameItem("زبيب", "🍇"), GameItem("تمر", "🌴"), GameItem("تين", "🍈")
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
    GameItem("حمار", "🫏"), GameItem("ديك رومي", "🦃"), GameItem("أوزة", "🦆")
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
    GameItem("طائرة ورقية", "🪁"), GameItem("دمية", "🧸")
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
    GameItem("مغارة", "🦇"), GameItem("جزيرة مهجورة", "🏝️"), GameItem("مسبح أولمبي", "🏊")
  ]
};

const List<String> avatars = ["🦊", "🐼", "🦁", "🐯", "🐸", "🐵", "🐧", "🦉", "🐺", "🐱", "🐶", "🦄"];

class PartyGameApp extends StatelessWidget {
  const PartyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خمّنها', // Updated spelling
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar', 'AE')],
      locale: const Locale('ar', 'AE'),
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme),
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("🤔", style: TextStyle(fontSize: 80)).animate().scale(duration: 800.ms, curve: Curves.bounceOut),
                      const SizedBox(height: 10),
                      const Text(
                        "خمّنها", // Updated spelling
                        style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white),
                      ).animate().fadeIn().slideY(begin: -0.5, duration: 600.ms),
                      const SizedBox(height: 50),
                      HoverScale(
                        child: _buildMenuButton(
                          context, 
                          "ابدأ اللعب", 
                          Icons.play_arrow, 
                          Colors.amber, 
                          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PlayerSetupScreen())),
                          delay: 200.ms
                        ),
                      ),
                      const SizedBox(height: 20),
                      HoverScale(
                        child: _buildMenuButton(
                          context, 
                          "سجل الحفلات", 
                          Icons.history, 
                          Colors.white, 
                          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryScreen())),
                          delay: 400.ms
                        ),
                      ),
                      const SizedBox(height: 20),
                      HoverScale(
                        child: _buildMenuButton(
                          context, 
                          "المتصدرين 🏆", 
                          Icons.leaderboard, 
                          Colors.white, 
                          () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LeaderboardScreen())),
                          delay: 600.ms
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // NEW ADDED PHRASE
              const Padding(
                padding: EdgeInsets.only(bottom: 30.0, left: 20.0, right: 20.0),
                child: Text(
                  "لَا تَدَعِ اللَّعِبَ يُلْهِيكَ عَنِ الصَّلَاةِ.",
                  style: TextStyle(fontSize: 16, color: Colors.white70, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ).animate().fadeIn(delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String text, IconData icon, Color color, VoidCallback onTap, {required Duration delay}) {
    return SizedBox(
      width: 250,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.black),
        label: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
        _players = List<Map<String, String>>.from(jsonDecode(savedPlayers).map((e) => Map<String, String>.from(e)));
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
      List<String> availableAvatars = avatars.where((a) => !usedAvatars.contains(a)).toList();
      
      String newAvatar = availableAvatars.isNotEmpty 
          ? availableAvatars[_random.nextInt(availableAvatars.length)]
          : avatars[_random.nextInt(avatars.length)];

      setState(() {
        _players.add({
          "name": name,
          "avatar": newAvatar
        });
        _nameController.clear();
        _savePlayers();
      });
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
      appBar: AppBar(title: const Text('إعداد اللاعبين'), centerTitle: true, backgroundColor: Colors.transparent, elevation: 0),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)]),
        ),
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
                          fillColor: Colors.white,
                          hintText: 'اسم اللاعب',
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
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
                          backgroundColor: Colors.amber, foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text('إضافة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ).animate().fadeIn().slideY(begin: -1),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: _players.isEmpty
                      ? const Center(child: Text('أضف لاعبين للبدء', style: TextStyle(fontSize: 18, color: Colors.white70)))
                          .animate().fadeIn()
                      : ListView.builder(
                          itemCount: _players.length,
                          itemBuilder: (context, index) {
                            return Card(
                              elevation: 4,
                              margin: const EdgeInsets.only(bottom: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.deepPurple.shade50,
                                  child: Text(_players[index]['avatar']!, style: const TextStyle(fontSize: 24)),
                                ),
                                title: Text(_players[index]['name']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _removePlayer(index)),
                              ),
                            ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 1, curve: Curves.easeOutCubic);
                          },
                        ),
                ),
                HoverScale(
                  child: SizedBox(
                    width: double.infinity, height: 60,
                    child: ElevatedButton(
                      onPressed: _players.length < 2 ? null : () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryScreen(players: _players)));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber, foregroundColor: Colors.black,
                        disabledBackgroundColor: Colors.grey,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text('التالي: اختيار الفئة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)]),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: gameCategories.keys.toList().asMap().entries.map((entry) {
            int index = entry.key;
            String category = entry.value;
            
            return HoverScale(
              child: Card(
                elevation: 4, margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  title: Text(category, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.deepPurple),
                  onTap: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (context) => GameScreen(players: players, selectedCategory: category),
                    ));
                  },
                ),
              ),
            ).animate().fadeIn(delay: (index * 150).ms).scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
          }).toList(),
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
  final String selectedCategory;
  const GameScreen({super.key, required this.players, required this.selectedCategory});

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
    } catch (e) {}
  }

  void _startNewRound() {
    _choosingTimer?.cancel();
    
    final selectedPlayer = widget.players[_random.nextInt(widget.players.length)];
    final items = gameCategories[widget.selectedCategory]!;
    
    setState(() {
      currentSeekerName = selectedPlayer['name']!;
      currentSeekerAvatar = selectedPlayer['avatar']!;
      currentItem = items[_random.nextInt(items.length)];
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
        setState(() { currentShot++; }); 
        _isProcessingGuess = false; 
      }
    }
  }

  void _showResultDialog(bool isCorrect, int points) {
    showDialog(
      context: context, barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(isCorrect ? "إجابة صحيحة! 🎉" : "للأسف، خسرت! ❌", style: TextStyle(color: isCorrect ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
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
    // Ensure we get a fresh copy of the list to avoid caching issues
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
      context: context, barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("نتائج الحفلة 🏆", style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true, itemCount: sortedScores.length,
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
      appBar: AppBar(
        title: Text(widget.selectedCategory), centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.exit_to_app, color: Colors.red), onPressed: _closeParty, tooltip: "حفظ وإغلاق")],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)])),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500), 
            child: isChoosingPhase 
              ? _buildChoosingScreen() 
              : (isRevealPhase ? _buildRevealScreen() : _buildGuessingScreen())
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
        const Text("جاري اختيار اللاعب...", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))
            .animate().fadeIn().slideY(begin: -1),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Text(
            displayAvatar,
            style: const TextStyle(fontSize: 80),
          ).animate(onPlay: (controller) => controller.repeat()).shakeX(duration: 200.ms, hz: 5),
        ),
        const SizedBox(height: 20),
        Text(
          displayName,
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.amber),
        ).animate().fadeIn(),
      ],
    );
  }

  Widget _buildRevealScreen() {
    return Column(
      key: const ValueKey('reveal'), mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(currentSeekerAvatar, style: const TextStyle(fontSize: 100))
            .animate().scale(duration: 600.ms, curve: Curves.elasticOut),
        const SizedBox(height: 10),
        
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(15)),
          child: Text("اللاعب المختار:\n$currentSeekerName", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white), textAlign: TextAlign.center),
        ).animate().fadeIn(delay: 300.ms).slideY(begin: 1),
        
        const SizedBox(height: 20),
        Text("يا $currentSeekerName، أغلق عينيك!\nمرر الهاتف لباقي اللاعبين لرؤية العنصر.", style: const TextStyle(fontSize: 18, color: Colors.white70), textAlign: TextAlign.center)
            .animate().fadeIn(delay: 500.ms),
        
        const SizedBox(height: 40),
        HoverScale(
          child: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context, barrierDismissible: false,
                builder: (context) => AlertDialog(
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
                    Center(child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                      onPressed: () { 
                        Navigator.pop(context); 
                        setState(() { isRevealPhase = false; }); 
                      },
                      child: const Text("إخفاء وبدء التخمين", style: TextStyle(fontSize: 18)),
                    ))
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
            child: const Text("كشف العنصر السري", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ).animate().fadeIn(delay: 700.ms).scale(begin: const Offset(0.8, 0.8)),
      ],
    );
  }

  Widget _buildGuessingScreen() {
    return Column(
      key: const ValueKey('guessing'), mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.help_outline, size: 100, color: Colors.amber)
            .animate().slideY(begin: -1).fadeIn(),
        const SizedBox(height: 20),
        Text("دور: $currentSeekerName", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white))
            .animate().fadeIn().scale(),
        const SizedBox(height: 10),
        Text("المحاولة رقم: $currentShot من 3", style: const TextStyle(fontSize: 22, color: Colors.white70))
            .animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => _handleGuess(true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              child: const Text("صحيح", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            ).animate().fadeIn(delay: 300.ms).slideX(begin: 1),
            
            ElevatedButton(
              onPressed: () => _handleGuess(false),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              child: const Text("خطأ", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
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
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)])),
        child: _history.isEmpty 
          ? const Center(child: Text("لا يوجد سجل حتى الآن", style: TextStyle(color: Colors.white, fontSize: 20)))
              .animate().fadeIn()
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
                  child: ListTile(
                    title: Text("الفائز: ${winner.key} 🏆", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    subtitle: Text("التاريخ: ${match['date']}"),
                    trailing: Text("${winner.value} نقطة", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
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
      _allTimeScores = totalScores.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أفضل اللاعبين 🏆")),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF3F51B5), Color(0xFF9C27B0)])),
        child: _allTimeScores.isEmpty 
          ? const Center(child: Text("لم يتم لعب أي حفلة بعد", style: TextStyle(color: Colors.white, fontSize: 20)))
              .animate().fadeIn()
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
                      backgroundColor: index == 0 ? Colors.amber : Colors.grey.shade300,
                      child: Text(avatar, style: const TextStyle(fontSize: 24)),
                    ),
                    title: Text("${index + 1}. ${player.key}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    trailing: Text("${player.value} نقطة", style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold, fontSize: 18)),
                  ),
                ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 1, curve: Curves.easeOutCubic);
              },
            ),
      ),
    );
  }
}