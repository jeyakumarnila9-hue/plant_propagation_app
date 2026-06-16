import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'main.dart';
import 'history_screen.dart';
// CHANGE THIS FILENAME to match your actual database helper file name if it isn't app_storage.dart
import 'database_helper.dart';

class FifthVegetativeScreen extends StatefulWidget {
  final String language;
  final String classificationId;

  const FifthVegetativeScreen({
    super.key,
    required this.language,
    required this.classificationId,
  });

  @override
  State<FifthVegetativeScreen> createState() => _FifthVegetativeScreenState();
}

class _FifthVegetativeScreenState extends State<FifthVegetativeScreen> {
  int _selectedIndex = 1;

  // Track local state of favorited plant English names to dynamically render UI changes
  List<String> _favoritedPlants = [];

  // Custom data registry containing only vegetative propagation structures
  static const Map<String, Map<String, dynamic>> _vegetativeMasterLedger = {
    'field_crops': {
      'title_en': 'Field Crops',
      'title_ta': 'வயல் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Sugarcane', 'ta': 'கரும்பு', 'img': 'assets/images/plants/sugarcane.jpg'},
          ]
        },
        {
          'group_en': 'Tuber',
          'group_ta': 'கிழங்கு',
          'plants': [
            {'en': 'Tapioca / Cassava', 'ta': 'மரவள்ளிக்கிழங்கு', 'img': 'assets/images/plants/tapioca.jpg'},
          ]
        }
      ]
    },
    'vegetable_crops': {
      'title_en': 'Vegetable Crops',
      'title_ta': 'காயறி பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Tuber',
          'group_ta': 'கிழங்கு',
          'plants': [
            {'en': 'Potato', 'ta': 'உருளைக்கிழங்கு', 'img': 'assets/images/plants/potato.jpg'},
            {'en': 'Elephant Foot Yam', 'ta': 'சேனைக்கிழங்கு', 'img': 'assets/images/plants/yam.jpg'},
          ]
        },
        {
          'group_en': 'Rhizome',
          'group_ta': 'மட்டநிலத்தண்டு (இஞ்சி வகை)',
          'plants': [
            {'en': 'Ginger', 'ta': 'இஞ்சி', 'img': 'assets/images/plants/ginger.jpg'},
          ]
        },
        {
          'group_en': 'Corm',
          'group_ta': 'கந்தம் (சேப்பங்கிழங்கு வகை)',
          'plants': [
            {'en': 'Colocasia', 'ta': 'சேப்பங்கிழங்கு', 'img': 'assets/images/plants/colocasia.jpg'},
          ]
        },
        {
          'group_en': 'Bulb',
          'group_ta': 'குமிழ்வு (வெங்காய வகை)',
          'plants': [
            {'en': 'Onion', 'ta': 'வெங்காயம்', 'img': 'assets/images/plants/onion.jpg'},
            {'en': 'Garlic', 'ta': 'பூண்டு', 'img': 'assets/images/plants/garlic.jpg'},
          ]
        },
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Mint', 'ta': 'புதினா', 'img': 'assets/images/plants/mint.jpg'},
          ]
        },
        {
          'group_en': 'Root Tuber',
          'group_ta': 'வேர்க்கிழங்கு',
          'plants': [
            {'en': 'Sweet Potato', 'ta': 'சர்க்கரைவள்ளிக்கிழங்கு', 'img': 'assets/images/plants/sweet_potato.jpg'},
          ]
        }
      ]
    },
    'fruit_crops': {
      'title_en': 'Fruit Crops',
      'title_ta': 'பழப் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Grafting',
          'group_ta': 'ஒட்டுக்கட்டுதல் (கிராஃப்டிங்)',
          'plants': [
            {'en': 'Mango', 'ta': 'மாம்பழம்', 'img': 'assets/images/plants/mango.jpg'},
            {'en': 'Sapota', 'ta': 'சப்போட்டா', 'img': 'assets/images/plants/sapota.jpg'},
            {'en': 'Jackfruit', 'ta': 'பலாப்பழம்', 'img': 'assets/images/plants/jackfruit.jpg'},
          ]
        },
        {
          'group_en': 'Budding',
          'group_ta': 'மொட்டு ஒட்டுதல் (பட்டிங்)',
          'plants': [
            {'en': 'Lemon', 'ta': 'எலுமிச்சை', 'img': 'assets/images/plants/lemon.jpg'},
            {'en': 'Sweet Lime', 'ta': 'சாத்துக்குடி', 'img': 'assets/images/plants/sweet_lime.jpg'},
          ]
        },
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Grapes', 'ta': 'திராட்சை', 'img': 'assets/images/plants/grapes.jpg'},
            {'en': 'Dragon Fruit', 'ta': 'டிராகன் பழம்', 'img': 'assets/images/plants/dragon_fruit.jpg'},
          ]
        },
        {
          'group_en': 'Air Layering',
          'group_ta': 'விண் பதியன் (ஏர் லேயரிங்)',
          'plants': [
            {'en': 'Pomegranate', 'ta': 'மாதுளம்பழம்', 'img': 'assets/images/plants/pomegranate.jpg'},
            {'en': 'Guava', 'ta': 'கொய்யா', 'img': 'assets/images/plants/guava.jpg'},
          ]
        },
        {
          'group_en': 'Sucker',
          'group_ta': 'வேர்க்கன்று',
          'plants': [
            {'en': 'Banana', 'ta': 'வாழை', 'img': 'assets/images/plants/banana.jpg'},
            {'en': 'Pineapple', 'ta': 'அன்னாசி', 'img': 'assets/images/plants/pineapple.jpg'},
          ]
        },
        {
          'group_en': 'Runner',
          'group_ta': 'ஓடு தண்டு',
          'plants': [
            {'en': 'Strawberry', 'ta': 'ஸ்ட்ராபெர்ரி', 'img': 'assets/images/plants/strawberry.jpg'},
          ]
        }
      ]
    },
    'flowering_crops': {
      'title_en': 'Flowering Crops',
      'title_ta': 'பூக்கும் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Rose', 'ta': 'ரோஜா', 'img': 'assets/images/plants/rose.jpg'},
            {'en': 'Hibiscus', 'ta': 'செம்பருத்தி', 'img': 'assets/images/plants/hibiscus.jpg'},
            {'en': 'Bougainvillea', 'ta': 'காகிதப்பூ', 'img': 'assets/images/plants/bougainvillea.jpg'},
          ]
        },
        {
          'group_en': 'Layering',
          'group_ta': 'பதியன் போடுதல்',
          'plants': [
            {'en': 'Jasmine', 'ta': 'மல்லிகை', 'img': 'assets/images/plants/jasmine.jpg'},
          ]
        },
        {
          'group_en': 'Sucker',
          'group_ta': 'வேர்க்கன்று',
          'plants': [
            {'en': 'Chrysanthemum', 'ta': 'சாமந்தி / கீரான்', 'img': 'assets/images/plants/chrysanthemum.jpg'},
          ]
        },
        {
          'group_en': 'Bulb',
          'group_ta': 'குமிழ்வு',
          'plants': [
            {'en': 'Tuberose', 'ta': 'நிலச்சம்பங்கி', 'img': 'assets/images/plants/tuberose.jpg'},
          ]
        },
        {
          'group_en': 'Tuber',
          'group_ta': 'கிழங்கு',
          'plants': [
            {'en': 'Dahlia', 'ta': 'டாலியா', 'img': 'assets/images/plants/dahlia.jpg'},
          ]
        }
      ]
    },
    'medicinal_crops': {
      'title_en': 'Medicinal Crops',
      'title_ta': 'மூலிகை பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Adhatoda', 'ta': 'ஆடாதோடை', 'img': 'assets/images/plants/adhatoda.jpg'},
            {'en': 'Coleus', 'ta': 'கற்பூரவள்ளி', 'img': 'assets/images/plants/coleus.jpg'},
          ]
        },
        {
          'group_en': 'Rhizome',
          'group_ta': 'மட்டநிலத்தண்டு',
          'plants': [
            {'en': 'Turmeric', 'ta': 'மஞ்சள்', 'img': 'assets/images/plants/turmeric.jpg'},
          ]
        },
        {
          'group_en': 'Sucker',
          'group_ta': 'வேர்க்கன்று',
          'plants': [
            {'en': 'Lemongrass', 'ta': 'எலுமிச்சைப்புல்', 'img': 'assets/images/plants/lemongrass.jpg'},
          ]
        },
        {
          'group_en': 'Offset',
          'group_ta': 'சேய்வளர்ச்சி / மட்டத்தண்டு',
          'plants': [
            {'en': 'Aloe Vera', 'ta': 'சோற்றுக் கற்றாழை', 'img': 'assets/images/plants/aloe.jpg'},
          ]
        }
      ]
    },
    'plantation_crops': {
      'title_en': 'Plantation Crops',
      'title_ta': 'தோட்டப் பயிர்கள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Tea', 'ta': 'தேயிலை', 'img': 'assets/images/plants/tea.jpg'},
          ]
        },
        {
          'group_en': 'Budding',
          'group_ta': 'மொட்டு ஒட்டுதல்',
          'plants': [
            {'en': 'Coffee', 'ta': 'காபி', 'img': 'assets/images/plants/coffee.jpg'},
            {'en': 'Rubber', 'ta': 'ரப்பர்', 'img': 'assets/images/plants/rubber.jpg'},
          ]
        },
        {
          'group_en': 'Vine Cutting',
          'group_ta': 'கொடி கட்டிங்',
          'plants': [
            {'en': 'Black Pepper', 'ta': 'மிளகு', 'img': 'assets/images/plants/pepper.jpg'},
          ]
        },
        {
          'group_en': 'Rhizome',
          'group_ta': 'மட்டநிலத்தண்டு',
          'plants': [
            {'en': 'Cardamom', 'ta': 'ஏலக்காய்', 'img': 'assets/images/plants/cardamom.jpg'},
          ]
        }
      ]
    },
    'tree_species': {
      'title_en': 'Tree Species',
      'title_ta': 'மர வகைகள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Gliricidia', 'ta': 'சீமை அகத்தி / சீமை கிளுவை', 'img': 'assets/images/plants/gliricidia.jpg'},
          ]
        },
        {
          'group_en': 'Root Sucker',
          'group_ta': 'வேர்க்கன்று',
          'plants': [
            {'en': 'Bamboo', 'ta': 'மூங்கில்', 'img': 'assets/images/plants/bamboo.jpg'},
          ]
        }
      ]
    },
    'aquatic_plants': {
      'title_en': 'Aquatic Plants',
      'title_ta': 'நீர்வாழ் தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Runner',
          'group_ta': 'ஓடு தண்டு',
          'plants': [
            {'en': 'Water Lettuce', 'ta': 'ஆகாயத்தாமரை (பிஸ்டியா)', 'img': 'assets/images/plants/water_lettuce.jpg'},
          ]
        },
        {
          'group_en': 'Fragmentation',
          'group_ta': 'துண்டாதல் பெருக்கம்',
          'plants': [
            {'en': 'Azolla', 'ta': 'அசோலா', 'img': 'assets/images/plants/azolla.jpg'},
          ]
        },
        {
          'group_en': 'Offset',
          'group_ta': 'சேய் தண்டு',
          'plants': [
            {'en': 'Water Hyacinth', 'ta': 'வெங்காயத்தாமரை', 'img': 'assets/images/plants/hyacinth.jpg'},
          ]
        }
      ]
    },
    'indoor_plants': {
      'title_en': 'Indoor Plants',
      'title_ta': 'உள்அரங்கு தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Money Plant', 'ta': 'மணி பிளான்ட்', 'img': 'assets/images/plants/money_plant.jpg'},
          ]
        },
        {
          'group_en': 'Leaf',
          'group_ta': 'இலை இனப்பெருக்கம்',
          'plants': [
            {'en': 'Snake Plant', 'ta': 'ஸ்நேக் பிளான்ட்', 'img': 'assets/images/plants/snake_plant.jpg'},
          ]
        },
        {
          'group_en': 'Root Division',
          'group_ta': 'வேர்ப்பிரிப்பு முறை',
          'plants': [
            {'en': 'Peace Lily', 'ta': 'பீஸ் லில்லி', 'img': 'assets/images/plants/peace_lily.jpg'},
          ]
        }
      ]
    },
    'wild_and_western_ghats': {
      'title_en': 'Wild & Western Ghats',
      'title_ta': 'காட்டு மற்றும் மேற்கு மலை தாவரங்கள்',
      'subgroups': [
        {
          'group_en': 'Rhizome',
          'group_ta': 'மட்டநிலத்தண்டு',
          'plants': [
            {'en': 'Wild Turmeric', 'ta': 'கஸ்தூரி மஞ்சள்', 'img': 'assets/images/plants/wild_turmeric.jpg'},
          ]
        },
        {
          'group_en': 'Root Sucker',
          'group_ta': 'வேர்க்கன்று',
          'plants': [
            {'en': 'Forest Bamboo', 'ta': 'காட்டு மூங்கில்', 'img': 'assets/images/plants/forest_bamboo.jpg'},
          ]
        }
      ]
    },
    'cactus_and_succulents': {
      'title_en': 'Cactus & Succulents',
      'title_ta': 'கள்ளி மற்றும் சதைப்பற்றுள்ளவை',
      'subgroups': [
        {
          'group_en': 'Stem Cutting',
          'group_ta': 'தண்டு கட்டிங்',
          'plants': [
            {'en': 'Pencil Cactus', 'ta': 'கள்ளி முள் / திருகு கள்ளி', 'img': 'assets/images/plants/pencil_cactus.jpg'},
          ]
        },
        {
          'group_en': 'Offset',
          'group_ta': 'சேய் தண்டு',
          'plants': [
            {'en': 'Agave', 'ta': 'கற்றாழை வகை (ஆகாவே)', 'img': 'assets/images/plants/agave.jpg'},
          ]
        }
      ]
    },
    'spice_and_condiment': {
      'title_en': 'Spice & Condiment',
      'title_ta': 'நறுமணப் பொருட்கள்',
      'subgroups': [
        {
          'group_en': 'Vine Cutting',
          'group_ta': 'கொடி முறிப்பு விளிம்பு',
          'plants': [
            {'en': 'Betel Vine', 'ta': 'வெற்றிலைக்கொடி', 'img': 'assets/images/plants/betel_vine.jpg'},
          ]
        },
        {
          'group_en': 'Bark',
          'group_ta': 'மரப்பட்டை',
          'plants': [
            {'en': 'Cinnamon', 'ta': 'இலவங்கப்பட்டை', 'img': 'assets/images/plants/cinnamon.jpg'},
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

  /// Initial load of saved database plants into local state memory
  Future<void> _loadFavorites() async {
    final favorites = await AppStorage.getFavorites();
    setState(() {
      _favoritedPlants = favorites;
    });
  }

  /// Interactive toggle handle for local UI changes and disk writes
  Future<void> _handleFavoriteToggle(String plantEnName, String plantDisplayName, bool isTa) async {
    await AppStorage.toggleFavorite(plantEnName);
    await _loadFavorites(); // Refresh local list state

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

    final categoryData = _vegetativeMasterLedger[widget.classificationId] ?? {
      'title_en': 'Unknown Category',
      'title_ta': 'அறியப்படாத வகை',
      'subgroups': []
    };

    String mainTitle = isTa ? categoryData['title_ta']! : categoryData['title_en']!;
    String subHeader = isTa ? 'விதையில்லா பெருக்கம்' : 'Vegetative Propagation';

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
                                    // --- 1. LOG TO HISTORY TRACKER ---
                                    await AppStorage.addToHistory(plantEnName);

                                    String msg = isTa
                                        ? "$plantDisplayName மேலாண்மை வழிகாட்டி"
                                        : "Accessing $plantDisplayName profile";
                                    _showSnackBar(msg);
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
                                // --- 2. FAVORITES TOGGLE BUTTON ---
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