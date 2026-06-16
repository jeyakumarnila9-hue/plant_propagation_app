import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:firebase_core/firebase_core.dart'; // Handles background cloud connection
import 'firebase_options.dart'; // Automatically built by the FlutterFire setup tool
import 'second_screen.dart';

void main() async {
  // 1. Ensure the native Flutter architecture bindings are ready
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Launch the live link with your Firebase Cloud project
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const AppStateContainer(
      child: MainEntryShell(),
    ),
  );
}

class MainEntryShell extends StatelessWidget {
  const MainEntryShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}

// ==========================================
// GLOBAL APP STATE CONTAINER (THEME & LANG)
// ==========================================
class AppStateContainer extends StatefulWidget {
  final Widget child;
  const AppStateContainer({super.key, required this.child});

  static _AppStateContainerState of(BuildContext context) {
    return context.findAncestorStateOfType<_AppStateContainerState>()!;
  }

  @override
  State<AppStateContainer> createState() => _AppStateContainerState();
}

class _AppStateContainerState extends State<AppStateContainer> {
  String _language = 'en';
  ThemeMode _themeMode = ThemeMode.light;

  String get currentLanguage => _language;
  ThemeMode get currentThemeMode => _themeMode;

  void changeLanguage(String newLang) {
    setState(() {
      _language = newLang;
    });
  }

  void changeTheme(ThemeMode newMode) {
    setState(() {
      _themeMode = newMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFDFDFD),
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        fontFamily: 'Georgia',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(color: Colors.white),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      themeMode: _themeMode,
      home: widget.child,
    );
  }
}

// ==========================================
// THE SPLASH SCREEN
// ==========================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;
  String _loadingText = "Getting things ready...";

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  void _startLoading() {
    Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!mounted) return;
      setState(() {
        if (_progress < 1.0) {
          _progress += 0.01;
          if (_progress < 0.4) {
            _loadingText = "Getting things ready...";
          } else if (_progress >= 0.4 && _progress < 0.8) {
            _loadingText = "Preparing this...";
          } else {
            _loadingText = "Let's go!";
          }
        } else {
          timer.cancel();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D3B36), Color(0xFF05211E)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.eco, size: 80, color: Color(0xFFE6D5A7)),
              const SizedBox(height: 10),
              const Text(
                "Plant",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const Text(
                "PROPAGATION",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFE6D5A7),
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 100),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 6,
                        backgroundColor: Colors.white10,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFE6D5A7),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: Text(
                        _loadingText,
                        key: ValueKey<String>(_loadingText),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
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
}

// ==========================================
// THE HOME SCREEN WITH VIDEO BACKGROUND
// ==========================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/videos/background_video.mp4')
      ..initialize().then((_) {
        _controller.setLooping(true);
        _controller.setVolume(0);
        _controller.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateContainer.of(context);
    bool isTa = appState.currentLanguage == 'ta';

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _controller.value.isInitialized
                ? FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            )
                : Container(color: Colors.black),
          ),
          Container(color: Colors.black.withOpacity(0.3)),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _buildHeaderIcon(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SettingsScreen(),
                            ),
                          );
                        },
                        child: const Icon(
                          Icons.settings_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(40),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Column(
                          children: [
                            Text(
                              isTa ? 'தாவர பெருக்கம்' : 'Plant Propagation',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isTa ? 32 : 38,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isTa
                                  ? 'ஒவ்வொரு கிளையிலும் ஒளிந்துள்ள இயற்கையின் அதிசயத்தைக் கண்டறியுங்கள்'
                                  : 'Finding the magic in every cutting.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
                  child: SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SecondScreen(
                              language: appState.currentLanguage,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C853),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(35),
                        ),
                      ),
                      child: Text(
                        isTa ? 'தொடங்குக' : 'Get Started',
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon({required VoidCallback onTap, required Widget child}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white24),
        ),
        child: child,
      ),
    );
  }
}

// ==========================================
// INTERACTIVE SETTINGS SCREEN
// ==========================================
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateContainer.of(context);
    bool isTa = appState.currentLanguage == 'ta';
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    Color iconAndTitleColor = isDarkMode ? Colors.white : const Color(0xFF114B28);
    Color cardColor = isDarkMode ? const Color(0xFF1E2622) : const Color(0xFFF1F5F2);
    Color subtitleColor = isDarkMode ? Colors.white70 : Colors.black54;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: iconAndTitleColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isTa ? "அமைப்புகள்" : "Settings",
          style: TextStyle(
            color: iconAndTitleColor,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            fontFamily: 'Serif',
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          Text(
            isTa ? "பயன்பாட்டு விருப்பங்கள்" : "App Preferences",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.grey[300] : const Color(0xFF55705F),
              letterSpacing: 1.2,
              fontFamily: 'Sans-Serif',
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.g_translate_rounded, color: iconAndTitleColor),
              title: Text(
                isTa ? "பயன்பாட்டு மொழி" : "App Language Selection",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              subtitle: Text(
                isTa ? "தற்போதைய நிலை: தமிழ்" : "Current: English",
                style: TextStyle(
                  fontFamily: 'Sans-Serif',
                  fontSize: 13,
                  color: subtitleColor,
                ),
              ),
              trailing: Icon(Icons.keyboard_arrow_down_rounded, color: iconAndTitleColor),
              onTap: () => _showLanguagePicker(context, appState, isTa),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.dark_mode_rounded, color: iconAndTitleColor),
              title: Text(
                isTa ? "காட்சி தீம் மாற்றி" : "Theme Engine Mode",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              subtitle: Text(
                appState.currentThemeMode == ThemeMode.dark
                    ? (isTa ? "இருண்ட தீம்" : "Dark Mode")
                    : appState.currentThemeMode == ThemeMode.light
                    ? (isTa ? "ஒளி தீம்" : "Light Mode")
                    : (isTa ? "கணினி இயல்பு" : "System Default"),
                style: TextStyle(
                  fontFamily: 'Sans-Serif',
                  fontSize: 13,
                  color: subtitleColor,
                ),
              ),
              trailing: PopupMenuButton<ThemeMode>(
                icon: Icon(Icons.unfold_more_rounded, color: iconAndTitleColor),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onSelected: (ThemeMode mode) => appState.changeTheme(mode),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Text(isTa ? "ஒளி தீம்" : "Light Mode"),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: Text(isTa ? "இருண்ட தீம்" : "Dark Mode"),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Text(isTa ? "கணினி இயல்பு" : "System Default"),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            isTa ? "தகவல் பிரிவு" : "Information Hub",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.grey[300] : const Color(0xFF55705F),
              letterSpacing: 1.2,
              fontFamily: 'Sans-Serif',
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.info_outline_rounded, color: iconAndTitleColor),
              title: Text(
                isTa ? "செயலி பற்றி" : "About This App",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Serif',
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              subtitle: Text(
                isTa ? "பதிப்பு மற்றும் நிபுணர் குழு விவரங்கள்" : "Version and expert contributors logs",
                style: TextStyle(
                  fontFamily: 'Sans-Serif',
                  fontSize: 12,
                  color: subtitleColor,
                ),
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: iconAndTitleColor),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AboutScreen(lang: appState.currentLanguage),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, dynamic appState, bool isTa) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: isDarkMode ? const Color(0xFF1E2622) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isTa ? "மொழியைத் தேர்ந்தெடுக்கவும்" : "Select System Language",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : const Color(0xFF0F381F),
                fontFamily: 'Serif',
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text(
                "English",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              trailing: appState.currentLanguage == 'en'
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xFF00C853))
                  : null,
              onTap: () {
                appState.changeLanguage('en');
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              title: Text(
                "தமிழ் (Tamil)",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              trailing: appState.currentLanguage == 'ta'
                  ? const Icon(Icons.check_circle_rounded, color: Color(0xFF00C853))
                  : null,
              onTap: () {
                appState.changeLanguage('ta');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// THE INTEGRATED ABOUT SCREEN LOGIC
// ==========================================
class AboutScreen extends StatelessWidget {
  final String lang;
  const AboutScreen({super.key, required this.lang});

  @override
  Widget build(BuildContext context) {
    bool isTa = lang == 'ta';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF9FFF9),
      appBar: AppBar(
        title: Text(
          isTa ? "செயலி பற்றி" : "About App",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1B5E20),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              isTa ? "தாவர பெருக்கம் பற்றி" : "About Plant Propagation",
            ),
            Text(
              isTa
                  ? "தோட்டம் வளர்ப்பது ஒரு ஆடம்பரமாக இருக்கக்கூடாது, இயற்கை என்பது ஒரு மர்மமாக இருக்கக்கூடாது என்ற எளிய நம்பிக்கையிலிருந்து 'தாவர பெருக்கம்' பிறந்தது. உங்கள் தாவரங்களை பெருக்குவதற்கான குறுக்கு வழிகளை உங்களுக்கு வழங்குவதற்காக, கடினமான பாடப்புத்தகங்கள் மற்றும் குழப்பமான கலைச்சொற்களை நாங்கள் நீக்கிவிட்டோம்."
                  : "Plant Propagation was born from a simple belief: Gardening shouldn't be a luxury, and nature shouldn't be a mystery. We have stripped away the dense textbooks and confusing jargon to give you the 'short-cuts' to multiplying your plants.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "யாருக்கானது இது?" : "Who Is This For?"),
            _bulletItem(
              isTa
                  ? "மாணவர்கள்: உங்கள் ஆர்வத்தை ஒரு எதிர்கால வணிகமாக மாற்றவும். புதிய பசுமை ஸ்டார்ட்-அப் யோசனைகளைத் தூண்டுவதற்கு வளர்ச்சியின் அறிவியலைக் கற்றுக் கொள்ளுங்கள்."
                  : "Students: Turn your curiosity into a future business. Learn the science of growth to spark new green startup ideas.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "இல்லத்தரசிகள்: உங்கள் வீட்டையும் அமைதியான படிக்கட்டுகளையும் மாற்றியமைக்கவும். உங்கள் குடும்பத்திற்காக புதினா மற்றும் மல்லி போன்ற சமையலறை கழிவுகளைப் பயன்படுத்தி புதிய, ஆர்கானிக் கீரைகளை வளர்க்கவும்."
                  : "Homemakers: Transform your home and quiet staircases. Use kitchen scraps like mint and coriander to grow fresh, organic greens for your family.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "நகரவாசிகள்: சிறிய இடங்கள், பால்கனி தோட்டங்கள் அல்லது ஒவ்வொரு அங்குல பசுமையையும் அதிகரிக்க விரும்பும் 'படிக்கட்டுத் தோட்டங்களைக்' கொண்டவர்களுக்கு இது மிகச்சிறந்தது."
                  : "Urban Dwellers: Perfect for those with small spaces, balcony gardens, or 'Staircase Gardens' who want to maximize every inch of green.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "ஆரம்பநிலையாளர்கள்: மன அழுத்தத்தைக் குறைக்க விரும்பும் எவருக்கும். நீங்கள் இதற்கு முன் ஒரு செடியைக் கூட வளர்க்கவில்லை என்றால், தொடங்குவதற்கு இது உங்கள் பாதுகாப்பான இடமாகும்."
                  : "Beginners: For anyone looking to reduce stress. If you’ve never grown a plant before, this is your safe place to start.",
              isDark,
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எங்கள் அணுகுமுறை" : "Our Approach"),
            _bulletItem(
              isTa
                  ? "நீண்ட, சலிப்பான கையேடுகளுக்குப் பதிலாக, உயிர் எங்கு தொடங்குகிறது என்பதைத் துல்லியமாகக் காட்டும் குறுகிய 'விஷுவல் விஸ்பர்ஸ்' (Visual Whispers) மூலம் மாற்றுகிறோம்."
                  : "We replace long, boring manuals with short 'Visual Whispers' that show you exactly where life begins.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "ஆர்வத்தால் தூண்டப்பட்ட கற்றல்: ஒரு பரிசோதனையைத் தூண்டுவதற்குத் தேவையானவற்றை மட்டும் நாங்கள் உங்களுக்குக் காட்டுகிறோம். இது ஒரு உயிரியல் பாடம் அல்ல; இது உங்கள் வீட்டை ஓர் ஆய்வுக்கூடமாக மாற்றும் ஒரு அனுபவம்."
                  : "Curiosity-Driven Learning: We show you just enough to spark an experiment. It’s not a biology lesson; it’s a hands-on adventure that turns your home into a laboratory of life.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "ஓர் அங்குல விதி: மிகச்சிறிய சமையலறை கழிவு அல்லது தண்டு துண்டுகளை ஒரு முழுச் செடியாக மாற்றும் கலையில் தேர்ச்சி பெறுங்கள். உங்களிடம் ஒரு அங்குல பசுமை இருந்தால், உங்களிடம் ஒரு தோட்டம் இருக்கிறது."
                  : "The 'One-Inch' Rule: Master the art of turning the smallest kitchen scrap or stem cutting into a full-grown plant. If you have an inch of green, you have a garden.",
              isDark,
            ),
            _bulletItem(
              isTa
                  ? "மன அழுத்தமற்ற வளர்ச்சி: உங்கள் 'அமைதியான இடமாக' வடிவமைக்கப்பட்டுள்ள எங்கள் முறைகள், தவறு செய்து விடுவோமோ என்ற பயத்தை விட முதல் வேரின் மகிழ்ச்சியில் கவனம் செலுத்துகின்றன."
                  : "Stress-Free Growth: Designed to be your 'quiet space,' our methods focus on the joy of the very first root rather than the fear of making a mistake.",
              isDark,
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எது சாத்தியம்?" : "What is Possible"),
            Text(
              isTa
                  ? "மற்ற செயலிகள் உங்கள் செடியில் என்ன தவறு என்பதில் கவனம் செலுத்துகையில், தாவர பெருக்கம் எது சாத்தியம் என்பதில் கவனம் செலுத்துகிறது. நீங்களே முயற்சி செய்யத் தயாராகும் வரை 'சரியான வெட்டு'  முறையை மீண்டும் மீண்டும் காட்டும் எளிய வீடியோக்களை நாங்கள் பயன்படுத்துகிறோம்."
                  : "While other apps focus on what is wrong with your plant, Plant Propagation focuses on what is possible. We use simple, looped visuals showing you the 'perfect cut' over and over until you’re ready to try it yourself.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எமது தொலைநோக்கு" : "Our Vision"),
            Text(
              isTa
                  ? "சாதாரண மக்களை தன்னம்பிக்கை கொண்ட வளர்ப்பாளர்களாக மாற்றுவதே எங்கள் குறிக்கோள். ஒவ்வொரு ஜன்னல் ஓரமும் ஒரு வகுப்பறையாகவும், ஒவ்வொரு மாணவரும் ஒரு சிறு இலையிலிருந்து ஒரு தொழிலை உருவாக்கத் தெரிந்தவராகவும் இருக்கும் உலகத்தை நாங்கள் நாங்கள் கற்பனை செய்கிறோம்."
                  : "Our goal is to turn 'normal people' into confident growers. We envision a world where every windowsill is a classroom and every student knows how to build a business from a single leaf.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                isTa
                    ? "\"தாவர பெருக்கம்: ஒவ்வொரு கிளையிலும் ஒளிந்துள்ள இயற்கையின் அதிசயத்தைக் கண்டறியுங்கள்.\""
                    : "\"Plant Propagation: Finding the magic in every cutting.\"",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Divider(),
            const SizedBox(height: 20),
            _sectionHeader(
              isTa ? "வழிகாட்டிகள் மற்றும் உருவாக்குநர்கள்" : "Experts & Developers",
            ),
            _buildExpertCard(
              isTa ? "முனைவர் எஸ். ஸ்ரீதேவி" : "Dr. S. Sridevy",
              isTa
                  ? "பேராசிரியர் (கணினி அறிவியல்) மற்றும் துறைத் தலைவர், தாவர மூலக்கூறு உயிரியல் மற்றும் உயிர் தகவலியல் துறை"
                  : "Professor (computer science) and Professor of Department of Plant Molecular Biology and Bioinformatics",
              isTa
                  ? "தாவர மூலக்கூறு உயிரியல் மற்றும் உயிரிதொழில்நுட்ப மையம், தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                  : "Centre for Plant Molecular Biology and Biotechnology, Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
              "sridevys@gmail.com",
              isDark,
            ),
            const SizedBox(height: 16),
            _buildExpertCard(
              isTa ? "திவ்யா ஜெ" : "Divya J",
              isTa
                  ? "இளம் அறிவியல் (வேளாண் தகவல் தொழில்நுட்பம்)"
                  : "B.Tech(Agricultural Information Technology)",
              isTa
                  ? "வேளாண் பொறியியல் கல்லூரி மற்றும் ஆராய்ச்சி நிறுவனம், தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                  : "Agricultural Engineering College and Research Institute, Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
              "divya.ait.2023@tnau.ac.in",
              isDark,
            ),
            const SizedBox(height: 16),
            _buildExpertCard(
              isTa ? "தேவிஸ்ரீ ரா" : "Devisri R",
              isTa
                  ? "இளம் அறிவியல் (வேளாண் தகவல் தொழில்நுட்பம்)"
                  : "B.Tech(Agricultural Information Technology)",
              isTa
                  ? "வேளாண் பொறியியல் கல்லூரி மற்றும் ஆராய்ச்சி நிறுவனம்,  தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                  : "Agricultural Engineering College and Research Institute,  Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
              "devisri.ait.2023@tnau.ac.in",
              isDark,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1B5E20),
        ),
      ),
    );
  }

  Widget _bulletItem(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.eco, size: 16, color: Colors.green),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                height: 1.4,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpertCard(
      String name,
      String role,
      String institution,
      String email,
      bool isDark,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E2622) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
        border: Border.all(color: Colors.green.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            role,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            institution,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white70 : Colors.black54,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            email,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF1B5E20),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}