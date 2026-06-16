import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'fifth_screen.dart';
import 'fifth_vegetative_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final String language;
  const FavoritesScreen({super.key, required this.language});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Map<String, String>> _favPlantDetails = [];
  bool _isLoading = true;

  // Global plant dataset dictionary map to parse image paths and categories
  final Map<String, Map<String, String>> _globalPlantRegistry = {
    'Rice': {'ta': 'நெல்', 'img': 'assets/images/plants/rice.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Pearl Millet': {'ta': 'கம்பு', 'img': 'assets/images/plants/pearl_millet.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Finger Millet': {'ta': 'கேழ்வரகு', 'img': 'assets/images/plants/finger_millet.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Black Gram': {'ta': 'உளுந்து', 'img': 'assets/images/plants/black_gram.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Green Gram': {'ta': 'பாசிப்பயறு', 'img': 'assets/images/plants/green_gram.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Pigeon Pea': {'ta': 'துவரம்பருப்பு', 'img': 'assets/images/plants/pigeon_pea.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Groundnut': {'ta': 'நிலக்கடலை', 'img': 'assets/images/plants/groundnut.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Sesame': {'ta': 'எள்', 'img': 'assets/images/plants/sesame.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Cotton': {'ta': 'பருத்தி', 'img': 'assets/images/plants/cotton.jpg', 'type': 'seed', 'cat': 'field_crops'},
    'Tomato': {'ta': 'தக்காளி', 'img': 'assets/images/plants/tomato.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Chili Pepper': {'ta': 'மிளகாய்', 'img': 'assets/images/plants/chili.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Bitter Gourd': {'ta': 'பாகற்காய்', 'img': 'assets/images/plants/bitter_gourd.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Pumpkin': {'ta': 'பூசணிக்காய்', 'img': 'assets/images/plants/pumpkin.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Amaranthus': {'ta': 'கீரை', 'img': 'assets/images/plants/amaranthus.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Coriander': {'ta': 'கொத்தமல்லி', 'img': 'assets/images/plants/coriander.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Cabbage': {'ta': 'முட்டைகோஸ்', 'img': 'assets/images/plants/cabbage.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Carrot': {'ta': 'கேரட்', 'img': 'assets/images/plants/carrot.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Radish': {'ta': 'முள்ளங்கி', 'img': 'assets/images/plants/radish.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Peas': {'ta': 'பட்டாணி', 'img': 'assets/images/plants/peas.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Okra': {'ta': 'வெண்டைக்காய்', 'img': 'assets/images/plants/okra.jpg', 'type': 'seed', 'cat': 'vegetable_crops'},
    'Papaya': {'ta': 'பப்பாளி', 'img': 'assets/images/plants/papaya.jpg', 'type': 'seed', 'cat': 'fruit_crops'},
    'Tamarind': {'ta': 'புளி', 'img': 'assets/images/plants/tamarind.jpg', 'type': 'seed', 'cat': 'fruit_crops'},
    'Indian Gooseberry': {'ta': 'நெல்லி', 'img': 'assets/images/plants/gooseberry.jpg', 'type': 'seed', 'cat': 'fruit_crops'},
    'Marigold': {'ta': 'சாமந்தி', 'img': 'assets/images/plants/marigold.jpg', 'type': 'seed', 'cat': 'flowering_crops'},
    'Tulsi': {'ta': 'துளசி', 'img': 'assets/images/plants/tulsi.jpg', 'type': 'seed', 'cat': 'medicinal_crops'},
    'Neem': {'ta': 'வேம்பு', 'img': 'assets/images/plants/neem.jpg', 'type': 'seed', 'cat': 'medicinal_crops'},
    'Ashwagandha': {'ta': 'அசுவகந்தா', 'img': 'assets/images/plants/ashwagandha.jpg', 'type': 'seed', 'cat': 'medicinal_crops'},
    'Nilavembu': {'ta': 'நிலவேம்பு', 'img': 'assets/images/plants/nilavembu.jpg', 'type': 'seed', 'cat': 'medicinal_crops'},
    'Arecanut': {'ta': 'பாக்கு', 'img': 'assets/images/plants/arecanut.jpg', 'type': 'seed', 'cat': 'plantation_crops'},
    'Cocoa': {'ta': 'கோகோ', 'img': 'assets/images/plants/cocoa.jpg', 'type': 'seed', 'cat': 'plantation_crops'},
    'Teak': {'ta': 'தேக்கு', 'img': 'assets/images/plants/teak.jpg', 'type': 'seed', 'cat': 'tree_species'},
    'Lotus': {'ta': 'தாமரை', 'img': 'assets/images/plants/lotus.jpg', 'type': 'seed', 'cat': 'aquatic_plants'},
    'Sugarcane': {'ta': 'கரும்பு', 'img': 'assets/images/plants/sugarcane.jpg', 'type': 'veg', 'cat': 'field_crops'},
    'Tapioca / Cassava': {'ta': 'மரவள்ளிக்கிழங்கு', 'img': 'assets/images/plants/tapioca.jpg', 'type': 'veg', 'cat': 'field_crops'},
    'Potato': {'ta': 'உருளைக்கிழங்கு', 'img': 'assets/images/plants/potato.jpg', 'type': 'veg', 'cat': 'vegetable_crops'},
    'Ginger': {'ta': 'இஞ்சி', 'img': 'assets/images/plants/ginger.jpg', 'type': 'veg', 'cat': 'vegetable_crops'},
    'Onion': {'ta': 'வெங்காயம்', 'img': 'assets/images/plants/onion.jpg', 'type': 'veg', 'cat': 'vegetable_crops'},
    'Garlic': {'ta': 'பூண்டு', 'img': 'assets/images/plants/garlic.jpg', 'type': 'veg', 'cat': 'vegetable_crops'},
    'Mint': {'ta': 'புதினா', 'img': 'assets/images/plants/mint.jpg', 'type': 'veg', 'cat': 'vegetable_crops'},
    'Mango': {'ta': 'மாம்பழம்', 'img': 'assets/images/plants/mango.jpg', 'type': 'veg', 'cat': 'fruit_crops'},
    'Sapota': {'ta': 'சப்போட்டா', 'img': 'assets/images/plants/sapota.jpg', 'type': 'veg', 'cat': 'fruit_crops'},
    'Jackfruit': {'ta': 'பலாப்பழம்', 'img': 'assets/images/plants/jackfruit.jpg', 'type': 'veg', 'cat': 'fruit_crops'},
    'Lemon': {'ta': 'எலுமிச்சை', 'img': 'assets/images/plants/lemon.jpg', 'type': 'veg', 'cat': 'fruit_crops'},
    'Banana': {'ta': 'வாழை', 'img': 'assets/images/plants/banana.jpg', 'type': 'veg', 'cat': 'fruit_crops'},
    'Rose': {'ta': 'ரோஜா', 'img': 'assets/images/plants/rose.jpg', 'type': 'veg', 'cat': 'flowering_crops'},
    'Hibiscus': {'ta': 'செம்பருத்தி', 'img': 'assets/images/plants/hibiscus.jpg', 'type': 'veg', 'cat': 'flowering_crops'},
    'Jasmine': {'ta': 'மல்லிகை', 'img': 'assets/images/plants/jasmine.jpg', 'type': 'veg', 'cat': 'flowering_crops'},
    'Aloe Vera': {'ta': 'சோற்றுக் கற்றாழை', 'img': 'assets/images/plants/aloe.jpg', 'type': 'veg', 'cat': 'medicinal_crops'},
    'Tea': {'ta': 'தேயிலை', 'img': 'assets/images/plants/tea.jpg', 'type': 'veg', 'cat': 'plantation_crops'},
    'Coffee': {'ta': 'காபி', 'img': 'assets/images/plants/coffee.jpg', 'type': 'veg', 'cat': 'plantation_crops'},
    'Money Plant': {'ta': 'மணி பிளான்ட்', 'img': 'assets/images/plants/money_plant.jpg', 'type': 'veg', 'cat': 'indoor_plants'},
  };

  @override
  void initState() {
    super.initState();
    _assembleFavorites();
  }

  Future<void> _assembleFavorites() async {
    List<String> rawKeys = await AppStorage.getFavorites();
    List<Map<String, String>> parsingList = [];

    for (String key in rawKeys) {
      if (_globalPlantRegistry.containsKey(key)) {
        parsingList.add({
          'en': key,
          'ta': _globalPlantRegistry[key]!['ta']!,
          'img': _globalPlantRegistry[key]!['img']!,
          'type': _globalPlantRegistry[key]!['type']!,
          'cat': _globalPlantRegistry[key]!['cat']!,
        });
      }
    }
    setState(() {
      _favPlantDetails = parsingList;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isTa = widget.language == 'ta';
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0C100D) : const Color(0xFFF4F9F5),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF0E1410) : Colors.white,
        elevation: 0,
        title: Text(
          isTa ? "எனக்கு பிடித்தவை" : "My Study Favorites",
          style: const TextStyle(color: Color(0xFF0A3319), fontWeight: FontWeight.bold, fontFamily: 'Serif'),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favPlantDetails.isEmpty
          ? Center(child: Text(isTa ? "விருப்பங்கள் எதுவும் இல்லை" : "Your study workspace tray is empty."))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _favPlantDetails.length,
        itemBuilder: (context, index) {
          final plant = _favPlantDetails[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(plant['img']!, width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(isTa ? plant['ta']! : plant['en']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(plant['type'] == 'seed' ? (isTa ? "விதை வழி" : "Seed Propagation") : (isTa ? "விதையில்லா வழி" : "Vegetative")),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () async {
                  await AppStorage.toggleFavorite(plant['en']!);
                  _assembleFavorites(); // refresh page view list
                },
              ),
              onTap: () {
                // Jump straight to the educational detailed analysis workspace
                if (plant['type'] == 'seed') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FifthScreen(
                        language: widget.language,
                        classificationId: plant['cat']!,
                        propagationType: 'seed',
                      ),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FifthVegetativeScreen(
                        language: widget.language,
                        classificationId: plant['cat']!,
                      ),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}