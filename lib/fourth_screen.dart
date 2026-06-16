import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'fifth_screen.dart';
import 'fifth_vegetative_screen.dart'; // Imported your new vegetative screen
import 'history_screen.dart'; // Imported history screen routing targets
import 'main.dart';

class FourthScreen extends StatefulWidget {
  final String language;
  final String classificationId;
  final String classificationLabel;

  const FourthScreen({
    super.key,
    required this.language,
    required this.classificationId,
    required this.classificationLabel,
  });

  @override
  State<FourthScreen> createState() => _FourthScreenState();
}

class _FourthScreenState extends State<FourthScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 1;

  // Comprehensive unique data profile ledger for all 13 classifications
  static const Map<String, Map<String, dynamic>> _classificationRegistry = {
    'field_crops': {
      'seed_img': 'assets/images/field_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/field_veg.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'vegetable_crops': {
      'seed_img': 'assets/images/veg_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/veg_cutting.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'fruit_crops': {
      'seed_img': 'assets/images/fruit_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/fruit_graft.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'flowering_crops': {
      'seed_img': 'assets/images/flower_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/flower_layer.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'medicinal_crops': {
      'seed_img': 'assets/images/medicinal_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/medicinal_rhizome.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'plantation_crops': {
      'seed_img': 'assets/images/plantation_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/plantation_clone.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'tree_species': {
      'seed_img': 'assets/images/tree_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/tree_coppice.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'aquatic_plants': {
      'seed_img': 'assets/images/aquatic_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/aquatic_runner.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'indoor_plants': {
      'seed_img': 'assets/images/indoor_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/indoor_leaf.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'wild_and_western_ghats': {
      'seed_img': 'assets/images/wild_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/wild_root.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'cactus_and_succulents': {
      'seed_img': 'assets/images/cactus_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/cactus_offset.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
    'spice_and_condiment': {
      'seed_img': 'assets/images/spice_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/spice_vine.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    },
  };

  @override
  Widget build(BuildContext context) {
    bool isTa = widget.language == 'ta';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color baseBgColor = isDark ? const Color(0xFF0C100D) : const Color(0xFFF4F9F5);
    Color cardBgColor = isDark ? const Color(0xFF141C17) : Colors.white;
    Color labelPanelBgColor = isDark ? const Color(0xFF19241E) : const Color(0xFFF0F7F3);
    Color brandGreen = isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319);

    final currentConfig = _classificationRegistry[widget.classificationId] ?? {
      'seed_img': 'assets/images/generic_seed.jpg',
      'seed_label_en': 'Seed Propagation',
      'seed_label_ta': 'விதை இனப்பெருக்கம்',
      'veg_img': 'assets/images/generic_veg.jpg',
      'veg_label_en': 'Vegetative Propagation',
      'veg_label_ta': 'விதையில்லா பெருக்கம்',
    };

    String seedTitle = isTa ? currentConfig['seed_label_ta']! : currentConfig['seed_label_en']!;
    String vegTitle = isTa ? currentConfig['veg_label_ta']! : currentConfig['veg_label_en']!;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: baseBgColor,
      extendBody: true,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: isDark ? const Color(0xFF0E1410) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: brandGreen, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isTa ? "தாவர இனப்பெருக்கம்" : "Plant Propagation",
          style: TextStyle(
            color: brandGreen,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            fontFamily: 'Serif',
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: brandGreen.withOpacity(0.3), width: 1.5),
              ),
              child: Text(
                widget.classificationLabel,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: brandGreen,
                  fontFamily: 'Serif',
                ),
              ),
            ),
            const SizedBox(height: 28),

            _buildActionCard(
              imageUrl: currentConfig['seed_img']!,
              label: seedTitle,
              isDark: isDark,
              cardBg: cardBgColor,
              panelBg: labelPanelBgColor,
              brandColor: brandGreen,
              isSeed: true,
            ),
            const SizedBox(height: 24),

            _buildActionCard(
              imageUrl: currentConfig['veg_img']!,
              label: vegTitle,
              isDark: isDark,
              cardBg: cardBgColor,
              panelBg: labelPanelBgColor,
              brandColor: brandGreen,
              isSeed: false,
            ),
            const SizedBox(height: 140),
          ],
        ),
      ),
      bottomNavigationBar: _buildSafeBottomNavigationBar(isTa),
      floatingActionButton: FloatingActionButton(
        elevation: 6,
        backgroundColor: const Color(0xFF0A3319),
        shape: const CircleBorder(),
        child: const Icon(Icons.photo_camera_rounded, color: Colors.white, size: 28),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SecondScreen(language: widget.language)),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildActionCard({
    required String imageUrl,
    required String label,
    required bool isDark,
    required Color cardBg,
    required Color panelBg,
    required Color brandColor,
    required bool isSeed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? const Color(0xFF1E2B22) : const Color(0xFFE2EDE5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.4) : const Color(0xFF0A3319).withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              // Dynamically routes based on whether the selected card is Seed or Vegetative
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => isSeed
                      ? FifthScreen(
                    language: widget.language,
                    classificationId: widget.classificationId,
                    propagationType: 'seed',
                  )
                      : FifthVegetativeScreen(
                    language: widget.language,
                    classificationId: widget.classificationId,
                  ),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 160,
                  child: Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: isDark ? const Color(0xFF19241E) : const Color(0xFFEAF5EE),
                        child: Icon(Icons.eco_rounded, color: brandColor, size: 44),
                      );
                    },
                  ),
                ),
                Container(
                  color: panelBg,
                  padding: const EdgeInsets.all(18.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319),
                            fontFamily: 'Sans-Serif',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, color: brandColor, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSafeBottomNavigationBar(bool isTa) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 9,
      elevation: 24,
      color: const Color(0xFF062210),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(child: _buildNavigationItem(Icons.grid_view_rounded, isTa ? "இல்லம்" : "Home", 0)),
          Expanded(child: _buildNavigationItem(Icons.format_list_bulleted_rounded, isTa ? "வகைகள்" : "Categories", 1)),
          const SizedBox(width: 48),
          Expanded(child: _buildNavigationItem(Icons.history_toggle_off_rounded, isTa ? "வரலாறு" : "History", 2)),
          Expanded(child: _buildNavigationItem(Icons.settings_rounded, isTa ? "அமைப்புகள்" : "Settings", 3)),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SecondScreen(language: widget.language)),
            );
          } else if (index == 1) {
            // Already inside Categories nested branch layout stack context
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          } else if (index == 2) {
            setState(() => _selectedIndex = 2);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)),
            ).then((_) {
              // Resets the selection state highlight back to Categories layout configuration
              setState(() => _selectedIndex = 1);
            });
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF81C784) : Colors.white.withOpacity(0.65), size: 24),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF81C784) : Colors.white.withOpacity(0.65),
                fontSize: 11,
                fontFamily: 'Sans-Serif',
              ),
            ),
          ],
        ),
      ),
    );
  }
}