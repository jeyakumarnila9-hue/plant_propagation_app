import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'main.dart';
import 'history_screen.dart';
import 'database_helper.dart';
import 'rice_lesson_screen.dart';

class FifthScreen extends StatefulWidget {
  final String language;
  final String classificationId;
  final String propagationType; // 'seed' or 'vegetative'

  const FifthScreen({
    super.key,
    required this.language,
    required this.classificationId,
    required this.propagationType,
  });

  @override
  State<FifthScreen> createState() => _FifthScreenState();
}

class _FifthScreenState extends State<FifthScreen> {
  int _selectedIndex = 1;
  List<String> _favoritedPlants = [];

  static const Map<String, Map<String, dynamic>> _plantMasterLedger = {
    'field_crops': {
      'title_en': 'Field Crops',
      'title_ta': 'வயல் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Cereals',
          'group_ta': 'தானியங்கள்',
          'plants': [
            {'en': 'Rice', 'ta': 'நெல்', 'img': 'assets/images/plants/rice.jpg'},
            {'en': 'Pearl Millet', 'ta': 'கம்பு', 'img': 'assets/images/plants/pearl_millet.jpg'},
            {'en': 'Finger Millet', 'ta': 'கேழ்வரகு', 'img': 'assets/images/plants/finger_millet.jpg'},
          ]
        },
        {
          'group_en': 'Pulses',
          'group_ta': 'பருப்பு வகைகள்',
          'plants': [
            {'en': 'Black Gram', 'ta': 'உளுந்து', 'img': 'assets/images/plants/black_gram.jpg'},
            {'en': 'Green Gram', 'ta': 'பாசிப்பயறு', 'img': 'assets/images/plants/green_gram.jpg'},
            {'en': 'Pigeon Pea', 'ta': 'துவரம்பருப்பு', 'img': 'assets/images/plants/pigeon_pea.jpg'},
          ]
        },
        {
          'group_en': 'Oil Seeds',
          'group_ta': 'எண்ணெய் வித்துக்கள்',
          'plants': [
            {'en': 'Groundnut', 'ta': 'நிலக்கடலை', 'img': 'assets/images/plants/groundnut.jpg'},
            {'en': 'Sesame', 'ta': 'எள்', 'img': 'assets/images/plants/sesame.jpg'},
          ]
        },
        {
          'group_en': 'Fiber Crops',
          'group_ta': 'நார் பயிர்கள்',
          'plants': [
            {'en': 'Cotton', 'ta': 'பருத்தி', 'img': 'assets/images/plants/cotton.jpg'},
          ]
        }
      ]
    },
    'vegetable_crops': {
      'title_en': 'Vegetable Crops',
      'title_ta': 'காய்கறி பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Solanaceous',
          'group_ta': 'கத்தரி குடும்பம்',
          'plants': [
            {'en': 'Tomato', 'ta': 'தக்காளி', 'img': 'assets/images/plants/tomato.jpg'},
            {'en': 'Chili Pepper', 'ta': 'மிளகாய்', 'img': 'assets/images/plants/chili.jpg'},
          ]
        },
        {
          'group_en': 'Cucurbits',
          'group_ta': 'கொடிவகைக் காயறிகள்',
          'plants': [
            {'en': 'Bitter Gourd', 'ta': 'பாகற்காய்', 'img': 'assets/images/plants/bitter_gourd.jpg'},
            {'en': 'Pumpkin', 'ta': 'பூசணிக்காய்', 'img': 'assets/images/plants/pumpkin.jpg'},
          ]
        },
        {
          'group_en': 'Leafy Vegetables',
          'group_ta': 'கீரை வகைகள்',
          'plants': [
            {'en': 'Amaranthus', 'ta': 'கீரை', 'img': 'assets/images/plants/amaranthus.jpg'},
            {'en': 'Coriander', 'ta': 'கொத்தமல்லி', 'img': 'assets/images/plants/coriander.jpg'},
          ]
        },
        {
          'group_en': 'Cole Crops',
          'group_ta': 'முட்டைகோஸ் குடும்பம்',
          'plants': [
            {'en': 'Cabbage', 'ta': 'முட்டைகோஸ்', 'img': 'assets/images/plants/cabbage.jpg'},
          ]
        },
        {
          'group_en': 'Root Vegetables',
          'group_ta': 'கிழங்கு மற்றும் வேர் காய்கறிகள்',
          'plants': [
            {'en': 'Carrot', 'ta': 'கேரட்', 'img': 'assets/images/plants/carrot.jpg'},
            {'en': 'Radish', 'ta': 'முள்ளங்கி', 'img': 'assets/images/plants/radish.jpg'},
          ]
        },
        {
          'group_en': 'Legume Vegetables',
          'group_ta': 'பயறுவகை காய்கறிகள்',
          'plants': [
            {'en': 'Peas', 'ta': 'பட்டாணி', 'img': 'assets/images/plants/peas.jpg'},
          ]
        },
        {
          'group_en': 'Others',
          'group_ta': 'இதர காய்கறிகள்',
          'plants': [
            {'en': 'Okra', 'ta': 'வெண்டைக்காய்', 'img': 'assets/images/plants/okra.jpg'},
          ]
        }
      ]
    },
    'fruit_crops': {
      'title_en': 'Fruit Crops',
      'title_ta': 'பழப் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Fruits',
          'group_ta': 'பழங்கள்',
          'plants': [
            {'en': 'Papaya', 'ta': 'பப்பாளி', 'img': 'assets/images/plants/papaya.jpg'},
            {'en': 'Tamarind', 'ta': 'புளி', 'img': 'assets/images/plants/tamarind.jpg'},
            {'en': 'Indian Gooseberry', 'ta': 'நெல்லி', 'img': 'assets/images/plants/gooseberry.jpg'},
          ]
        }
      ]
    },
    'flowering_crops': {
      'title_en': 'Flowering Crops',
      'title_ta': 'பூக்கும் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Flowers',
          'group_ta': 'மலர்கள்',
          'plants': [
            {'en': 'Marigold', 'ta': 'சாமந்தி', 'img': 'assets/images/plants/marigold.jpg'},
          ]
        }
      ]
    },
    'medicinal_crops': {
      'title_en': 'Medicinal Crops',
      'title_ta': 'மூலிகை பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Herbs',
          'group_ta': 'மூலிகைகள்',
          'plants': [
            {'en': 'Tulsi', 'ta': 'துளசி', 'img': 'assets/images/plants/tulsi.jpg'},
            {'en': 'Neem', 'ta': 'வேம்பு', 'img': 'assets/images/plants/neem.jpg'},
            {'en': 'Ashwagandha', 'ta': 'அசுவகந்தா', 'img': 'assets/images/plants/ashwagandha.jpg'},
            {'en': 'Nilavembu', 'ta': 'நிலவேம்பு', 'img': 'assets/images/plants/nilavembu.jpg'},
          ]
        }
      ]
    },
    'plantation_crops': {
      'title_en': 'Plantation Crops',
      'title_ta': 'தோட்டப் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Estate Varieties',
          'group_ta': 'தோட்ட வகைகள்',
          'plants': [
            {'en': 'Arecanut', 'ta': 'பாக்கு', 'img': 'assets/images/plants/arecanut.jpg'},
            {'en': 'Cocoa', 'ta': 'கோகோ', 'img': 'assets/images/plants/cocoa.jpg'},
          ]
        }
      ]
    },
    'tree_species': {
      'title_en': 'Tree Species',
      'title_ta': 'மர வகைகள்',
      'subgroups': [
        {
          'group_en': 'Timber Trees',
          'group_ta': 'மரக்கட்டை மரங்கள்',
          'plants': [
            {'en': 'Teak', 'ta': 'தேக்கு', 'img': 'assets/images/plants/teak.jpg'},
          ]
        },
        {
          'group_en': 'Avenue Trees',
          'group_ta': 'நிழல் தரும் சாலை மரங்கள்',
          'plants': [
            {'en': 'Rain Tree', 'ta': 'தூங்குமூஞ்சி மரம்', 'img': 'assets/images/plants/rain_tree.jpg'},
            {'en': 'Gulmohar', 'ta': 'நெருப்புக்கொன்றை', 'img': 'assets/images/plants/gulmohar.jpg'},
          ]
        },
        {
          'group_en': 'Native Trees',
          'group_ta': 'நாட்டு மரங்கள்',
          'plants': [
            {'en': 'Neem', 'ta': 'வேப்பமரம்', 'img': 'assets/images/plants/neem_tree.jpg'},
            {'en': 'Banyan', 'ta': 'ஆலமரம்', 'img': 'assets/images/plants/banyan.jpg'},
          ]
        },
        {
          'group_en': 'Forestry Trees',
          'group_ta': 'வன மரங்கள்',
          'plants': [
            {'en': 'Eucalyptus', 'ta': 'யூகலிப்டஸ்', 'img': 'assets/images/plants/eucalyptus.jpg'},
            {'en': 'Casuarina', 'ta': 'சவுக் மரம்', 'img': 'assets/images/plants/casuarina.jpg'},
          ]
        }
      ]
    },
    'aquatic_plants': {
      'title_en': 'Aquatic Plants',
      'title_ta': 'நீர்வாழ் தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Water Plants',
          'group_ta': 'நீர்வாழ் தாவரங்கள்',
          'plants': [
            {'en': 'Lotus', 'ta': 'தாமரை', 'img': 'assets/images/plants/lotus.jpg'},
          ]
        }
      ]
    },
    'indoor_plants': {
      'title_en': 'Indoor Plants',
      'title_ta': 'உள்அரங்கு தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Houseplants',
          'group_ta': 'வீட்டுத் தாவரங்கள்',
          'plants': [
            {'en': 'Areca Palm', 'ta': 'அரேகா பாம்', 'img': 'assets/images/plants/areca_palm.jpg'},
          ]
        }
      ]
    },
    'wild_and_western_ghats': {
      'title_en': 'Wild & Western Ghats',
      'title_ta': 'காட்டு மற்றும் மேற்கு மலை தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Mountain Flora',
          'group_ta': 'மலைத் தாவரங்கள்',
          'plants': [
            {'en': 'Neelakurinji', 'ta': 'நீலக்குறிஞ்சி', 'img': 'assets/images/plants/neelakurinji.jpg'},
          ]
        }
      ]
    },
    'cactus_and_succulents': {
      'title_en': 'Cactus & Succulents',
      'title_ta': 'கள்ளி மற்றும் சதைப்பற்றுள்ளவை',
      'subgroups': [
        {
          'group_en': 'Desert Varieties',
          'group_ta': 'வறண்ட நில வகைகள்',
          'plants': [
            {'en': 'Opuntia', 'ta': 'சப்பாத்திக் கள்ளி', 'img': 'assets/images/plants/opuntia.jpg'},
          ]
        }
      ]
    },
    'spice_and_condiment': {
      'title_en': 'Spice & Condiment',
      'title_ta': 'நறுமணப் பொருட்கள்',
      'subgroups': [
        {
          'group_en': 'Spices',
          'group_ta': 'நறுமணப் பொருட்கள்',
          'plants': [
            {'en': 'Mustard', 'ta': 'கடுகு', 'img': 'assets/images/plants/mustard.jpg'},
            {'en': 'Fenugreek', 'ta': 'வெந்தயம்', 'img': 'assets/images/plants/fenugreek.jpg'},
          ]
        }
      ]
    }
  };

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await AppStorage.getFavorites();
    setState(() {
      _favoritedPlants = favorites;
    });
  }

  Future<void> _handleFavoriteToggle(String plantEnName, String plantDisplayName, bool isTa) async {
    await AppStorage.toggleFavorite(plantEnName);
    await _loadFavorites();

    bool saved = _favoritedPlants.contains(plantEnName);
    String message = isTa
        ? (saved ? "$plantDisplayName சேமிக்கப்பட்டது" : "$plantDisplayName நீக்கப்பட்டது")
        : (saved ? "Saved $plantDisplayName to Favorites" : "Removed $plantDisplayName");

    _showSnackBar(message);
  }

  void _showSnackBar(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text, style: const TextStyle(fontFamily: 'Sans-Serif', fontWeight: FontWeight.w500)),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: const Color(0xFF0A3319),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isTa = widget.language == 'ta';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color baseBgColor = isDark ? const Color(0xFF0C100D) : const Color(0xFFF4F9F5);
    Color cardBgColor = isDark ? const Color(0xFF141C17) : Colors.white;
    Color brandGreen = isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319);
    Color titleTextCol = isDark ? Colors.white : const Color(0xFF0A3319);
    Color subGroupBadgeCol = isDark ? const Color(0xFF19241E) : const Color(0xFFEAF5EE);

    final categoryData = _plantMasterLedger[widget.classificationId] ?? {
      'title_en': 'Unknown Category',
      'title_ta': 'அறியப்படாத வகை',
      'subgroups': []
    };

    String mainTitle = isTa ? categoryData['title_ta']! : categoryData['title_en']!;

    String subHeader = widget.propagationType == 'seed'
        ? (isTa ? 'விதை இனப்பெருக்கம்' : 'Seed Propagation')
        : (isTa ? 'விதையில்லா பெருக்கம்' : 'Vegetative Propagation');

    List subgroups = categoryData['subgroups'] ?? [];

    return Scaffold(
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
          isTa ? "தாவரப் பட்டியல்" : "Plant Registry",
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
            Text(
              mainTitle,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: titleTextCol,
                fontFamily: 'Serif',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: brandGreen.withOpacity(0.85),
                fontFamily: 'Sans-Serif',
              ),
            ),
            const SizedBox(height: 24),

            if (subgroups.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60.0),
                  child: Text(
                    isTa ? "தாவரங்கள் எதுவும் இல்லை" : "No plants found.",
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),

            ...subgroups.map((group) {
              List plantsList = group['plants'] ?? [];
              if (plantsList.isEmpty) return const SizedBox.shrink();

              String groupTitle = isTa ? group['group_ta']! : group['group_en']!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 14),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: subGroupBadgeCol,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      groupTitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: brandGreen,
                        letterSpacing: 0.5,
                        fontFamily: 'Sans-Serif',
                      ),
                    ),
                  ),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: plantsList.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      var plant = plantsList[index];
                      String plantEnName = plant['en']!;
                      String plantDisplayName = isTa ? plant['ta']! : plantEnName;
                      bool isFavorited = _favoritedPlants.contains(plantEnName);

                      return Container(
                        decoration: BoxDecoration(
                          color: cardBgColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark ? const Color(0xFF1E2B22) : const Color(0xFFE2EDE5),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(isDark ? 0.3 : 0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(19),
                          child: Material(
                            color: Colors.transparent,
                            child: Stack(
                              children: [
                                InkWell(
                                  onTap: () async {
                                    await AppStorage.addToHistory(plantEnName);

                                    if (plantEnName.toLowerCase() == 'rice') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => RiceLessonEngineScreen(
                                            initialLanguageCode: widget.language,
                                          ),
                                        ),
                                      );
                                    } else {
                                      String msg = isTa
                                          ? "$plantDisplayName மேலாண்மை வழிகாட்டி"
                                          : "Accessing $plantDisplayName profile";
                                      _showSnackBar(msg);
                                    }
                                  },
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        child: Image.asset(
                                          plant['img']!,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              color: isDark ? const Color(0xFF19241E) : const Color(0xFFEAF5EE),
                                              child: Icon(Icons.grass_rounded, color: brandGreen, size: 38),
                                            );
                                          },
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                        alignment: Alignment.center,
                                        child: Text(
                                          plantDisplayName,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: isDark ? Colors.white70 : const Color(0xFF0A3319),
                                            fontFamily: 'Sans-Serif',
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.black45 : Colors.white.withOpacity(0.8),
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                      constraints: const BoxConstraints(),
                                      padding: const EdgeInsets.all(6),
                                      icon: Icon(
                                        isFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                        color: isFavorited ? Colors.redAccent : brandGreen,
                                        size: 20,
                                      ),
                                      onPressed: () => _handleFavoriteToggle(plantEnName, plantDisplayName, isTa),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              );
            }),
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
          Expanded(child: _buildNavigationItem(Icons.grid_view_rounded, isTa ? "இல்லம்" : "Home", 0, isTa)),
          Expanded(child: _buildNavigationItem(Icons.format_list_bulleted_rounded, isTa ? "வகைகள்" : "Categories", 1, isTa)),
          const SizedBox(width: 48),
          Expanded(child: _buildNavigationItem(Icons.history_toggle_off_rounded, isTa ? "வரலாறு" : "History", 2, isTa)),
          Expanded(child: _buildNavigationItem(Icons.settings_rounded, isTa ? "அமைப்புகள்" : "Settings", 3, isTa)),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(IconData icon, String label, int index, bool isTa) {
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
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 2) {
            setState(() => _selectedIndex = 2);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)),
            ).then((_) {
              setState(() => _selectedIndex = 1);
            });
          } else if (index == 3) {
            // Placeholder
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