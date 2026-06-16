import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'main.dart';
import 'fourth_screen.dart';
import 'fifth_screen.dart';
import 'fifth_vegetative_screen.dart';
import 'database_helper.dart';
import 'favorites_screen.dart'; // ✅ Imported full-screen favorites view
import 'history_screen.dart';   // ✅ Imported full-screen history tracker

class ThirdScreen extends StatefulWidget {
  final String language;
  const ThirdScreen({super.key, required this.language});

  @override
  State<ThirdScreen> createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final int _selectedIndex = 1;

  List<String> _favoritedPlantNames = [];

  // Macro-categories configuration list
  final List<Map<String, String>> _allClassifications = [
    {'id': 'field_crops', 'label_en': 'Field Crops', 'label_ta': 'வயல் பயிர்கள்', 'image': 'assets/images/field_crops.jpg'},
    {'id': 'vegetable_crops', 'label_en': 'Vegetable Crops', 'label_ta': 'காய்கறி பயிர்கள்', 'image': 'assets/images/vegetables.jpg'},
    {'id': 'fruit_crops', 'label_en': 'Fruit Crops', 'label_ta': 'பழப் பயிர்கள்', 'image': 'assets/images/fruits.jpg'},
    {'id': 'flowering_crops', 'label_en': 'Flowering Crops', 'label_ta': 'பூக்கும் பயிர்கள்', 'image': 'assets/images/flowering.jpg'},
    {'id': 'medicinal_crops', 'label_en': 'Medicinal Crops', 'label_ta': 'மூலிகை பயிர்கள்', 'image': 'assets/images/medicinal.jpg'},
    {'id': 'plantation_crops', 'label_en': 'Plantation Crops', 'label_ta': 'தோட்டப் பயிர்கள்', 'image': 'assets/images/plantation.jpg'},
    {'id': 'tree_species', 'label_en': 'Tree Species', 'label_ta': 'மர வகைகள்', 'image': 'assets/images/trees.jpg'},
    {'id': 'aquatic_plants', 'label_en': 'Aquatic Plants', 'label_ta': 'நீர்வாழ் தாவரங்கள்', 'image': 'assets/images/aquatic.jpg'},
    {'id': 'indoor_plants', 'label_en': 'Indoor Plants', 'label_ta': 'உள்அரங்கு தாவரங்கள்', 'image': 'assets/images/indoor.jpg'},
    {'id': 'wild_and_western_ghats', 'label_en': 'Wild & Western Ghats', 'label_ta': 'காட்டு மற்றும் மேற்கு மலை தாவரங்கள்', 'image': 'assets/images/wild.jpg'},
    {'id': 'cactus_and_succulents', 'label_en': 'Cactus & Succulents', 'label_ta': 'கள்ளி மற்றும் சதைப்பற்றுள்ளவை', 'image': 'assets/images/cactus.jpg'},
    {'id': 'spice_and_condiment', 'label_en': 'Spice & Condiment', 'label_ta': 'நறுமணப் பொருட்கள்', 'image': 'assets/images/spices.jpg'},
  ];

  // Seed Propagation Database Matrix
  static const Map<String, List<Map<String, String>>> _seedPlants = {
    'field_crops': [
      {'en': 'Rice', 'ta': 'நெல்', 'img': 'assets/images/plants/rice.jpg'},
      {'en': 'Pearl Millet', 'ta': 'கம்பு', 'img': 'assets/images/plants/pearl_millet.jpg'},
      {'en': 'Finger Millet', 'ta': 'கேழ்வரகு', 'img': 'assets/images/plants/finger_millet.jpg'},
      {'en': 'Black Gram', 'ta': 'உளுந்து', 'img': 'assets/images/plants/black_gram.jpg'},
      {'en': 'Green Gram', 'ta': 'பாசிப்பயறு', 'img': 'assets/images/plants/green_gram.jpg'},
      {'en': 'Pigeon Pea', 'ta': 'துவரம்பருப்பு', 'img': 'assets/images/plants/pigeon_pea.jpg'},
      {'en': 'Groundnut', 'ta': 'நிலக்கடலை', 'img': 'assets/images/plants/groundnut.jpg'},
      {'en': 'Sesame', 'ta': 'எள்', 'img': 'assets/images/plants/sesame.jpg'},
      {'en': 'Cotton', 'ta': 'பருத்தி', 'img': 'assets/images/plants/cotton.jpg'},
    ],
    'vegetable_crops': [
      {'en': 'Tomato', 'ta': 'தக்காளி', 'img': 'assets/images/plants/tomato.jpg'},
      {'en': 'Chili Pepper', 'ta': 'மிளகாய்', 'img': 'assets/images/plants/chili.jpg'},
      {'en': 'Bitter Gourd', 'ta': 'பாகற்காய்', 'img': 'assets/images/plants/bitter_gourd.jpg'},
      {'en': 'Pumpkin', 'ta': 'பூசணிக்காய்', 'img': 'assets/images/plants/pumpkin.jpg'},
      {'en': 'Amaranthus', 'ta': 'கீரை', 'img': 'assets/images/plants/amaranthus.jpg'},
      {'en': 'Coriander', 'ta': 'கொத்தமல்லி', 'img': 'assets/images/plants/coriander.jpg'},
      {'en': 'Cabbage', 'ta': 'முட்டைகோஸ்', 'img': 'assets/images/plants/cabbage.jpg'},
      {'en': 'Carrot', 'ta': 'கேரட்', 'img': 'assets/images/plants/carrot.jpg'},
      {'en': 'Radish', 'ta': 'முள்ளங்கி', 'img': 'assets/images/plants/radish.jpg'},
      {'en': 'Peas', 'ta': 'பட்டாணி', 'img': 'assets/images/plants/peas.jpg'},
      {'en': 'Okra', 'ta': 'வெண்டைக்காய்', 'img': 'assets/images/plants/okra.jpg'},
    ],
    'fruit_crops': [
      {'en': 'Papaya', 'ta': 'பப்பாளி', 'img': 'assets/images/plants/papaya.jpg'},
      {'en': 'Tamarind', 'ta': 'புளி', 'img': 'assets/images/plants/tamarind.jpg'},
      {'en': 'Indian Gooseberry', 'ta': 'நெல்லி', 'img': 'assets/images/plants/gooseberry.jpg'},
      {'en': 'Guava', 'ta': 'கொய்யா', 'img': 'assets/images/plants/guava.jpg'},
    ],
    'flowering_crops': [
      {'en': 'Marigold', 'ta': 'சாமந்தி', 'img': 'assets/images/plants/marigold.jpg'},
    ],
    'medicinal_crops': [
      {'en': 'Tulsi', 'ta': 'துளசி', 'img': 'assets/images/plants/tulsi.jpg'},
      {'en': 'Neem', 'ta': 'வேம்பு', 'img': 'assets/images/plants/neem.jpg'},
      {'en': 'Ashwagandha', 'ta': 'அசுவகந்தா', 'img': 'assets/images/plants/ashwagandha.jpg'},
      {'en': 'Nilavembu', 'ta': 'நிலவேம்பு', 'img': 'assets/images/plants/nilavembu.jpg'},
    ],
    'plantation_crops': [
      {'en': 'Arecanut', 'ta': 'பாக்கு', 'img': 'assets/images/plants/arecanut.jpg'},
      {'en': 'Cocoa', 'ta': 'கோகோ', 'img': 'assets/images/plants/cocoa.jpg'},
    ],
    'tree_species': [
      {'en': 'Teak', 'ta': 'தேக்கு', 'img': 'assets/images/plants/teak.jpg'},
      {'en': 'Rain Tree', 'ta': 'தூங்குமூஞ்சி மரம்', 'img': 'assets/images/plants/rain_tree.jpg'},
      {'en': 'Gulmohar', 'ta': 'நெருப்புக்கொன்றை', 'img': 'assets/images/plants/gulmohar.jpg'},
      {'en': 'Neem Tree', 'ta': 'வேப்பமரம்', 'img': 'assets/images/plants/neem_tree.jpg'},
      {'en': 'Banyan', 'ta': 'ஆலமரம்', 'img': 'assets/images/plants/banyan.jpg'},
      {'en': 'Eucalyptus', 'ta': 'யூகலிப்டஸ்', 'img': 'assets/images/plants/eucalyptus.jpg'},
      {'en': 'Casuarina', 'ta': 'சவுக் மரம்', 'img': 'assets/images/plants/casuarina.jpg'},
    ],
    'aquatic_plants': [
      {'en': 'Lotus', 'ta': 'தாமரை', 'img': 'assets/images/plants/lotus.jpg'},
    ],
    'indoor_plants': [
      {'en': 'Areca Palm', 'ta': 'அரேகா பாம்', 'img': 'assets/images/plants/areca_palm.jpg'},
    ],
    'wild_and_western_ghats': [
      {'en': 'Neelakurinji', 'ta': 'நீலக்குறிஞ்சி', 'img': 'assets/images/plants/neelakurinji.jpg'},
    ],
    'cactus_and_succulents': [
      {'en': 'Opuntia', 'ta': 'சப்பாத்திக் கள்ளி', 'img': 'assets/images/plants/opuntia.jpg'},
    ],
    'spice_and_condiment': [
      {'en': 'Mustard', 'ta': 'கடுகு', 'img': 'assets/images/plants/mustard.jpg'},
      {'en': 'Fenugreek', 'ta': 'வெந்தயம்', 'img': 'assets/images/plants/fenugreek.jpg'},
    ]
  };

  // Vegetative Propagation Database Matrix
  static const Map<String, List<Map<String, String>>> _vegPlants = {
    'field_crops': [
      {'en': 'Sugarcane', 'ta': 'கரும்பு', 'img': 'assets/images/plants/sugarcane.jpg'},
      {'en': 'Tapioca / Cassava', 'ta': 'மரவள்ளிக்கிழங்கு', 'img': 'assets/images/plants/tapioca.jpg'},
    ],
    'vegetable_crops': [
      {'en': 'Potato', 'ta': 'உருளைக்கிழங்கு', 'img': 'assets/images/plants/potato.jpg'},
      {'en': 'Elephant Foot Yam', 'ta': 'சேனைக்கிழங்கு', 'img': 'assets/images/plants/yam.jpg'},
      {'en': 'Ginger', 'ta': 'இஞ்சி', 'img': 'assets/images/plants/ginger.jpg'},
      {'en': 'Colocasia', 'ta': 'சேப்பங்கிழங்கு', 'img': 'assets/images/plants/colocasia.jpg'},
      {'en': 'Onion', 'ta': 'வெங்காயம்', 'img': 'assets/images/plants/onion.jpg'},
      {'en': 'Garlic', 'ta': 'பூண்டு', 'img': 'assets/images/plants/garlic.jpg'},
      {'en': 'Mint', 'ta': 'புதினா', 'img': 'assets/images/plants/mint.jpg'},
      {'en': 'Sweet Potato', 'ta': 'சர்க்கரைவள்ளிக்கிழங்கு', 'img': 'assets/images/plants/sweet_potato.jpg'},
    ],
    'fruit_crops': [
      {'en': 'Mango', 'ta': 'மாம்பழம்', 'img': 'assets/images/plants/mango.jpg'},
      {'en': 'Sapota', 'ta': 'சப்போட்டா', 'img': 'assets/images/plants/sapota.jpg'},
      {'en': 'Jackfruit', 'ta': 'பலாப்பழம்', 'img': 'assets/images/plants/jackfruit.jpg'},
      {'en': 'Lemon', 'ta': 'எலுமிச்சை', 'img': 'assets/images/plants/lemon.jpg'},
      {'en': 'Sweet Lime', 'ta': 'சாத்துக்குடி', 'img': 'assets/images/plants/sweet_lime.jpg'},
      {'en': 'Grapes', 'ta': 'திராட்சை', 'img': 'assets/images/plants/grapes.jpg'},
      {'en': 'Dragon Fruit', 'ta': 'டிராகன் பழம்', 'img': 'assets/images/plants/dragon_fruit.jpg'},
      {'en': 'Pomegranate', 'ta': 'மாதுளம்பழம்', 'img': 'assets/images/plants/pomegranate.jpg'},
      {'en': 'Banana', 'ta': 'வாழை', 'img': 'assets/images/plants/banana.jpg'},
      {'en': 'Pineapple', 'ta': 'அன்னாசி', 'img': 'assets/images/plants/pineapple.jpg'},
      {'en': 'Strawberry', 'ta': 'ஸ்ட்ராபெ러ரி', 'img': 'assets/images/plants/strawberry.jpg'},
      {'en': 'Guava', 'ta': 'கொய்யா', 'img': 'assets/images/plants/guava.jpg'},
    ],
    'flowering_crops': [
      {'en': 'Rose', 'ta': 'ரோஜா', 'img': 'assets/images/plants/rose.jpg'},
      {'en': 'Hibiscus', 'ta': 'செம்பருத்தி', 'img': 'assets/images/plants/hibiscus.jpg'},
      {'en': 'Bougainvillea', 'ta': 'காகிதப்பூ', 'img': 'assets/images/plants/bougainvillea.jpg'},
      {'en': 'Jasmine', 'ta': 'மல்லிகை', 'img': 'assets/images/plants/jasmine.jpg'},
      {'en': 'Chrysanthemum', 'ta': 'சாமந்தி / கீரான்', 'img': 'assets/images/plants/chrysanthemum.jpg'},
      {'en': 'Tuberose', 'ta': 'நிலச்சம்பங்கி', 'img': 'assets/images/plants/tuberose.jpg'},
      {'en': 'Dahlia', 'ta': 'டாலியா', 'img': 'assets/images/plants/dahlia.jpg'},
    ],
    'medicinal_crops': [
      {'en': 'Adhatoda', 'ta': 'ஆடாதோடை', 'img': 'assets/images/plants/adhatoda.jpg'},
      {'en': 'Coleus', 'ta': 'கற்பூரவள்ளி', 'img': 'assets/images/plants/coleus.jpg'},
      {'en': 'Turmeric', 'ta': 'மஞ்சள்', 'img': 'assets/images/plants/turmeric.jpg'},
      {'en': 'Lemongrass', 'ta': 'எலுமிச்சைப்புல்', 'img': 'assets/images/plants/lemongrass.jpg'},
      {'en': 'Aloe Vera', 'ta': 'சோற்றுக் கற்றாழை', 'img': 'assets/images/plants/aloe.jpg'},
    ],
    'plantation_crops': [
      {'en': 'Tea', 'ta': 'தேயிலை', 'img': 'assets/images/plants/tea.jpg'},
      {'en': 'Coffee', 'ta': 'காபி', 'img': 'assets/images/plants/coffee.jpg'},
      {'en': 'Rubber', 'ta': 'ரப்பர்', 'img': 'assets/images/plants/rubber.jpg'},
      {'en': 'Black Pepper', 'ta': 'மிளகு', 'img': 'assets/images/plants/pepper.jpg'},
      {'en': 'Cardamom', 'ta': 'ஏலக்காய்', 'img': 'assets/images/plants/cardamom.jpg'},
    ],
    'tree_species': [
      {'en': 'Gliricidia', 'ta': 'சீமை அகத்தி / சீமை கிளுவை', 'img': 'assets/images/plants/gliricidia.jpg'},
      {'en': 'Bamboo', 'ta': 'மூங்கில்', 'img': 'assets/images/plants/bamboo.jpg'},
    ],
    'aquatic_plants': [
      {'en': 'Water Lettuce', 'ta': 'ஆகாயத்தாமரை (பிஸ்டியா)', 'img': 'assets/images/plants/water_lettuce.jpg'},
      {'en': 'Azolla', 'ta': 'அசோலா', 'img': 'assets/images/plants/azolla.jpg'},
      {'en': 'Water Hyacinth', 'ta': 'வெங்காயத்தாமரை', 'img': 'assets/images/plants/hyacinth.jpg'},
    ],
    'indoor_plants': [
      {'en': 'Money Plant', 'ta': 'மணி பிளான்ட்', 'img': 'assets/images/plants/money_plant.jpg'},
      {'en': 'Snake Plant', 'ta': 'ஸ்நேக் பிளான்ட்', 'img': 'assets/images/plants/snake_plant.jpg'},
      {'en': 'Peace Lily', 'ta': 'பீஸ் லில்லி', 'img': 'assets/images/plants/peace_lily.jpg'},
    ],
    'wild_and_western_ghats': [
      {'en': 'Wild Turmeric', 'ta': 'கஸ்தூரி மஞ்சள்', 'img': 'assets/images/plants/wild_turmeric.jpg'},
      {'en': 'Forest Bamboo', 'ta': 'காட்டு மூங்கில்', 'img': 'assets/images/plants/forest_bamboo.jpg'},
    ],
    'cactus_and_succulents': [
      {'en': 'Pencil Cactus', 'ta': 'கள்ளி முள் / திருகு கள்ளி', 'img': 'assets/images/plants/pencil_cactus.jpg'},
      {'en': 'Agave', 'ta': 'கற்றாழை வகை (ஆகாவே)', 'img': 'assets/images/plants/agave.jpg'},
    ],
    'spice_and_condiment': [
      {'en': 'Betel Vine', 'ta': 'வெற்றிலைக்கொடி', 'img': 'assets/images/plants/betel_vine.jpg'},
      {'en': 'Cinnamon', 'ta': 'இலவங்கப்பட்டை', 'img': 'assets/images/plants/cinnamon.jpg'},
    ]
  };

  List<Map<String, dynamic>> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _loadFavoritesData();
    _populateDefaultGrid();
    _searchController.addListener(_performUnifiedSearch);
  }

  Future<void> _loadFavoritesData() async {
    List<String> savedFavs = await AppStorage.getFavorites();
    setState(() {
      _favoritedPlantNames = savedFavs;
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_performUnifiedSearch);
    _searchController.dispose();
    super.dispose();
  }

  void _populateDefaultGrid() {
    _searchResults = _allClassifications.map((item) => {
      'type': 'category',
      'id': item['id'],
      'label_en': item['label_en'],
      'label_ta': item['label_ta'],
      'image': item['image'],
    }).toList();
  }

  void _performUnifiedSearch() {
    final query = _searchController.text.toLowerCase().trim();
    if (query.isEmpty) {
      setState(() {
        _populateDefaultGrid();
      });
      return;
    }

    List<Map<String, dynamic>> contextMatchedList = [];

    for (var category in _allClassifications) {
      if (category['label_en']!.toLowerCase().contains(query) ||
          category['label_ta']!.toLowerCase().contains(query)) {
        contextMatchedList.add({
          'type': 'category',
          'id': category['id'],
          'label_en': category['label_en'],
          'label_ta': category['label_ta'],
          'image': category['image'],
        });
      }
    }

    _seedPlants.forEach((categoryId, plants) {
      for (var plant in plants) {
        if (plant['en']!.toLowerCase().contains(query) ||
            plant['ta']!.toLowerCase().contains(query)) {
          contextMatchedList.add({
            'type': 'plant_seed',
            'id': categoryId,
            'label_en': plant['en'],
            'label_ta': plant['ta'],
            'image': plant['img'],
          });
        }
      }
    });

    _vegPlants.forEach((categoryId, plants) {
      for (var plant in plants) {
        if (plant['en']!.toLowerCase().contains(query) ||
            plant['ta']!.toLowerCase().contains(query)) {
          bool duplicate = contextMatchedList.any((element) =>
          element['label_en'] == plant['en'] && element['type'] == 'plant_veg');
          if (!duplicate) {
            contextMatchedList.add({
              'type': 'plant_veg',
              'id': categoryId,
              'label_en': plant['en'],
              'label_ta': plant['ta'],
              'image': plant['img'],
            });
          }
        }
      }
    });

    setState(() {
      _searchResults = contextMatchedList;
    });
  }

  void _showSnackBar(String text, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text, style: const TextStyle(fontFamily: 'Sans-Serif', fontWeight: FontWeight.w500)),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: isError ? Colors.redAccent : const Color(0xFF0A3319),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isTa = widget.language == 'ta';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    Color baseBgColor = isDark ? const Color(0xFF0C100D) : const Color(0xFFF4F9F5);
    Color cardBgColor = isDark ? const Color(0xFF141C17) : Colors.white;
    Color searchBgColor = isDark ? const Color(0xFF1A241E) : const Color(0xFFEAF2EC);
    Color labelPanelBgColor = isDark ? const Color(0xFF19241E) : const Color(0xFFF0F7F3);
    Color brandGreen = isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319);
    Color textDarkColor = isDark ? const Color(0xFFEEEEEE) : const Color(0xFF051A0D);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: baseBgColor,
      extendBody: true,
      drawer: _buildAppDrawer(isTa),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: isDark ? const Color(0xFF0E1410) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu_rounded, color: brandGreen, size: 28),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: Text(
          isTa ? "தாவர இனப்பெருக்கம்" : "Plant Propagation",
          style: TextStyle(
            color: brandGreen,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            fontFamily: 'Serif',
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_rounded, color: Colors.redAccent, size: 26),
            onPressed: () {
              // ✅ Open full screen Favorites Playlist Screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritesScreen(language: widget.language)),
              ).then((_) => _loadFavoritesData()); // Refreshes heart styling on return
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Text(
              _searchController.text.isEmpty
                  ? (isTa ? "வகைகள் மூலம் தேடுங்கள்" : "Browse by category")
                  : (isTa ? "தேடல் முடிவுகள்" : "Search results"),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: textDarkColor,
                fontFamily: 'Serif',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: Container(
              decoration: BoxDecoration(
                color: searchBgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isDark ? const Color(0xFF25352B) : const Color(0xFFD3E4D8),
                  width: 1,
                ),
              ),
              child: TextField(
                controller: _searchController,
                style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontFamily: 'Sans-Serif', fontSize: 16),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded, color: isDark ? const Color(0xFF72937D) : const Color(0xFF436B53), size: 24),
                  hintText: isTa ? "தாவரங்கள் அல்லது வகைகளைத் தேடுங்கள்..." : "Search plants or categories...",
                  hintStyle: TextStyle(color: isDark ? const Color(0xFF53735F) : const Color(0xFF759480), fontSize: 15, fontFamily: 'Sans-Serif'),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear_rounded, color: Colors.grey),
                    onPressed: () => _searchController.clear(),
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                ),
              ),
            ),
          ),
          Expanded(
            child: _searchResults.isEmpty
                ? Center(
              child: Text(
                isTa ? "முடிவுகள் எதுவும் கிடைக்கவில்லை." : "No entries matched your criteria.",
                style: TextStyle(fontStyle: FontStyle.italic, fontSize: 16, fontFamily: 'Sans-Serif', color: isDark ? Colors.white60 : Colors.black54),
              ),
            )
                : GridView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24.0, 4.0, 24.0, 130.0),
              itemCount: _searchResults.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (context, index) {
                final item = _searchResults[index];
                final String currentName = isTa ? item['label_ta']! : item['label_en']!;
                final String plantEnglishName = item['label_en']!;
                final String itemType = item['type'];

                bool isItemFavorited = _favoritedPlantNames.contains(plantEnglishName);

                return Container(
                  decoration: BoxDecoration(
                    color: cardBgColor,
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
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(23)),
                                child: Image.asset(
                                  item['image']!,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: isDark ? const Color(0xFF19241E) : const Color(0xFFEAF5EE),
                                      child: Icon(
                                          itemType == 'category' ? Icons.eco_rounded : Icons.grass_rounded,
                                          color: brandGreen,
                                          size: 44
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Container(
                              color: labelPanelBgColor,
                              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    currentName,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319),
                                      fontFamily: 'Sans-Serif',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    itemType == 'category'
                                        ? (isTa ? "பிரிவு" : "Category")
                                        : (itemType == 'plant_seed'
                                        ? (isTa ? "விதை வழி" : "Via Seed")
                                        : (isTa ? "விதையில்லா வழி" : "Vegetative")),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: brandGreen.withOpacity(0.6),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Positioned.fill(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () async {
                                if (itemType == 'category') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => FourthScreen(
                                        language: widget.language,
                                        classificationId: item['id']!,
                                        classificationLabel: currentName,
                                      ),
                                    ),
                                  );
                                } else {
                                  // ✅ Continuous Database Writing Log Action
                                  await AppStorage.addToHistory(plantEnglishName);

                                  if (itemType == 'plant_seed') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FifthScreen(
                                          language: widget.language,
                                          classificationId: item['id']!,
                                          propagationType: 'seed',
                                        ),
                                      ),
                                    );
                                  } else if (itemType == 'plant_veg') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => FifthVegetativeScreen(
                                          language: widget.language,
                                          classificationId: item['id']!,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                        if (itemType != 'category')
                          Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              backgroundColor: Colors.white.withOpacity(0.9),
                              radius: 18,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  isItemFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                  color: isItemFavorited ? Colors.red : Colors.grey,
                                  size: 20,
                                ),
                                onPressed: () async {
                                  await AppStorage.toggleFavorite(plantEnglishName);
                                  _loadFavoritesData();
                                  _showSnackBar(isItemFavorited
                                      ? (isTa ? "விருப்பப் பட்டியலிலிருந்து நீக்கப்பட்டது" : "Removed from Favorites")
                                      : (isTa ? "விருப்பப் பட்டியலில் சேர்க்கப்பட்டது" : "Added to Favorites")
                                  );
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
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
            // Already active on screen
          } else if (index == 2) {
            // ✅ Routes straight to our newly initialized History Tracking Full UI Canvas
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingsScreen(),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isSelected ? const Color(0xFF81C784) : Colors.white.withOpacity(0.65), size: 24),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected ? const Color(0xFF81C784) : Colors.white.withOpacity(0.65),
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontFamily: 'Sans-Serif',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppDrawer(bool isTa) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Drawer(
      backgroundColor: isDark ? const Color(0xFF0F1411) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.horizontal(right: Radius.circular(28))),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 28),
            color: const Color(0xFF0A3319),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.eco_rounded, color: Color(0xFF0A3319), size: 32),
                ),
                const SizedBox(height: 20),
                Text(
                  isTa ? "தாவர இனப்பெருக்கம்" : "Plant Propagation",
                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
                ),
                const SizedBox(height: 4),
                Text(isTa ? "தாவர இனப்பெருக்க பகுப்பாய்வு மையம்" : "Botanical Analytics Hub", style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, fontWeight: FontWeight.w400, fontFamily: 'Sans-Serif')),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              children: [
                _buildDrawerItem(
                    Icons.grid_view_rounded,
                    const Color(0xFF0A3319),
                    isTa ? "இல்லம்" : "Home Dashboard",
                        () {
                      Navigator.pop(context);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SecondScreen(language: widget.language)),
                      );
                    }
                ),
                _buildDrawerItem(
                    Icons.favorite_rounded,
                    Colors.redAccent,
                    isTa ? "விருப்பமான தாவரங்கள்" : "Favorite Plants",
                        () {
                      Navigator.pop(context);
                      // ✅ Direct routing out of drawer onto Full Screen Playlist Panel
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FavoritesScreen(language: widget.language)),
                      ).then((_) => _loadFavoritesData());
                    }
                ),
                _buildDrawerItem(
                    Icons.access_time_filled_rounded,
                    const Color(0xFF0A3319),
                    isTa ? "வரலாறு" : "History",
                        () {
                      Navigator.pop(context);
                      // ✅ Direct routing out of drawer onto full screen history module
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)),
                      );
                    }
                ),
                _buildDrawerItem(
                    Icons.dns_rounded,
                    const Color(0xFF0A3319),
                    isTa ? "வகைகள்" : "Categories",
                        () {
                      Navigator.pop(context);
                      // Already on Categories panel workspace, close panel view
                    }
                ),
                _buildDrawerItem(
                    Icons.settings_rounded,
                    const Color(0xFF0A3319),
                    isTa ? "அமைப்புகள்" : "Settings",
                        () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SettingsScreen()),
                      );
                    }
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 28),
            child: Text(
                isTa ? "பதிப்பு 2.0.26 - வணிகரீதியான நிலையான பதிப்பு" : "v2.0.26 - Commercial Stable Build",
                style: TextStyle(color: Colors.grey[500], fontSize: 11, fontFamily: 'Sans-Serif', fontWeight: FontWeight.w500)
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, Color iconColor, String title, VoidCallback onTap) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: iconColor.withOpacity(0.07), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : const Color(0xFF0A3319), fontFamily: 'Serif')),
        onTap: onTap,
      ),
    );
  }
}