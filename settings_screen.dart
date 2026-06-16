import 'package:flutter/material.dart';
import 'settings_state.dart';
import 'about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateContainer.of(context);
    bool isTa = appState.currentLanguage == 'ta';
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    Color iconAndTitleColor = isDarkMode ? Colors.white : const Color(0xFF114B28);
    Color cardColor = isDarkMode ? const Color(0xFF1E2622) : const Color(0xFFF1F5F2);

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
        backgroundColor: Colors.transparent,
        elevation: 0,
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
              color: isDarkMode ? Colors.grey[400] : const Color(0xFF55705F),
              letterSpacing: 1.2,
              fontFamily: 'Sans-Serif',
            ),
          ),
          const SizedBox(height: 12),

          // Working Language Selector Button
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.g_translate_rounded, color: iconAndTitleColor),
              title: Text(isTa ? "பயன்பாட்டு மொழி" : "App Language Selection", style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Serif')),
              subtitle: Text(isTa ? "தற்போதைய நிலை: தமிழ்" : "Current: English", style: const TextStyle(fontFamily: 'Sans-Serif', fontSize: 13)),
              trailing: Icon(Icons.keyboard_arrow_down_rounded, color: iconAndTitleColor),
              onTap: () => _showLanguagePicker(context, appState, isTa),
            ),
          ),
          const SizedBox(height: 12),

          // Working Theme Selector Button
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.dark_mode_rounded, color: iconAndTitleColor),
              title: Text(isTa ? "காட்சி தீம் மாற்றி" : "Theme Engine Mode", style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Serif')),
              subtitle: Text(
                appState.currentThemeMode == ThemeMode.dark
                    ? (isTa ? "இருண்ட தீம்" : "Dark Mode")
                    : appState.currentThemeMode == ThemeMode.light
                    ? (isTa ? "ஒளி தீம்" : "Light Mode")
                    : (isTa ? "கணினி இயல்பு" : "System Default"),
                style: const TextStyle(fontFamily: 'Sans-Serif', fontSize: 13),
              ),
              trailing: PopupMenuButton<ThemeMode>(
                icon: Icon(Icons.unfold_more_rounded, color: iconAndTitleColor),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onSelected: (ThemeMode mode) => appState.changeTheme(mode),
                itemBuilder: (context) => [
                  PopupMenuItem(value: ThemeMode.light, child: Text(isTa ? "ஒளி தீம்" : "Light Mode")),
                  PopupMenuItem(value: ThemeMode.dark, child: Text(isTa ? "இருண்ட தீம்" : "Dark Mode")),
                  PopupMenuItem(value: ThemeMode.system, child: Text(isTa ? "கணினி இயல்பு" : "System Default")),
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
              color: isDarkMode ? Colors.grey[400] : const Color(0xFF55705F),
              letterSpacing: 1.2,
              fontFamily: 'Sans-Serif',
            ),
          ),
          const SizedBox(height: 12),

          // About App Action Button
          Card(
            elevation: 0,
            color: cardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Icon(Icons.info_outline_rounded, color: iconAndTitleColor),
              title: Text(isTa ? "செயலி பற்றி" : "About This App", style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Serif')),
              subtitle: Text(isTa ? "பதிப்பு மற்றும் நிபுணர் குழு விவரங்கள்" : "Version and expert contributors logs", style: const TextStyle(fontFamily: 'Sans-Serif', fontSize: 12)),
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
      backgroundColor: isDarkMode ? const Color(0xFF141C17) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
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
              trailing: appState.currentLanguage == 'en' ? const Icon(Icons.check_circle_rounded, color: Color(0xFF114B28)) : null,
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
              trailing: appState.currentLanguage == 'ta' ? const Icon(Icons.check_circle_rounded, color: Color(0xFF114B28)) : null,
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