import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img; // BITMAP RAW EXTRACTOR
import 'package:tflite_flutter/tflite_flutter.dart'; // NEW SECURE ML INTERPRETATION ENGINE
import 'third_screen.dart';
import 'history_screen.dart';
import 'database_helper.dart'; // Point this to wherever your AppStorage class code lives

class SecondScreen extends StatefulWidget {
  final String language;
  const SecondScreen({super.key, required this.language});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  // TFLite Model interpreter lifecycle state controller
  Interpreter? _interpreter;

  final ImagePicker _picker = ImagePicker();
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  // --- API STATE CONTROLLERS ---
  File? _selectedImage;
  bool _isAnalyzing = false;
  String _identificationResult = "";
  String _scientificNameResult = "";
  double _confidenceScore = 0.0;
  String _scanTypeDisplay = "";

  // --- API KEYS ---
  final String _plantNetApiKey = "2b10CEyCElxE48NrQjRS1i0AO";

  @override
  void initState() {
    super.initState();
    _loadLocalTfLiteModel();
  }

  // Pre-mounts and hot-loads model into isolated hardware thread buffers
  Future<void> _loadLocalTfLiteModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/models/plant_classifier.tflite');
      debugPrint("🚀 TFLite Specialist model compiled successfully.");
    } catch (e) {
      debugPrint("❌ Failure bootstrapping local model asset node: $e");
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _interpreter?.close(); // Safe structural hardware garbage compilation
    super.dispose();
  }

  // --- ENGINE 1: PLANTNET CLOUD API (Finds ALL Plant Species Globally) ---
  Future<void> _identifyPlantViaAPI() async {
    if (_selectedImage == null) return;

    bool isTa = widget.language == 'ta';

    setState(() {
      _isAnalyzing = true;
      _identificationResult = "";
      _scientificNameResult = "";
      _confidenceScore = 0.0;
      _scanTypeDisplay = isTa ? "பொது மேகக்கணி ஸ்கேன்" : "Global Cloud Scan";
    });

    try {
      var uri = Uri.parse("https://my-api.plantnet.org/v2/identify/all?api-key=$_plantNetApiKey");
      var request = http.MultipartRequest("POST", uri);

      var stream = http.ByteStream(_selectedImage!.openRead());
      var length = await _selectedImage!.length();
      var multipartFile = http.MultipartFile('images', stream, length,
          filename: _selectedImage!.path.split('/').last);

      request.files.add(multipartFile);
      request.fields['organs'] = 'leaf';

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['results'] != null && data['results'].isNotEmpty) {
          var bestMatch = data['results'][0];

          String speciesName = bestMatch['species']['scientificNameWithoutAuthor'] ?? "Unknown Species";
          double score = (bestMatch['score'] as num).toDouble() * 100;

          String commonName = "";
          List commonNamesList = bestMatch['species']['commonNames'] ?? [];
          if (commonNamesList.isNotEmpty) {
            commonName = commonNamesList[0];
          } else {
            commonName = speciesName;
          }

          setState(() {
            _identificationResult = commonName;
            _scientificNameResult = speciesName;
            _confidenceScore = score;
          });

          String apiLogPayload = jsonEncode({
            'actionType': 'Propagation',
            'details': isTa
                ? '$commonName ($speciesName) (பகுப்பாய்வு செய்யப்பட்டது)'
                : '$commonName ($speciesName) (Identified via AI Scan)',
            'timestamp': DateTime.now().toIso8601String(),
          });

          try {
            await AppStorage.addToHistory(apiLogPayload);
          } catch (dbError) {
            debugPrint("History cache skipped: $dbError");
          }

        } else {
          _setNoResultState();
        }
      } else {
        _setNoResultState();
      }
    } catch (e) {
      setState(() {
        _identificationResult = isTa
            ? "இணைப்பு பிழை ஏற்பட்டது."
            : "Network error connecting to verification servers.";
      });
    } finally {
      setState(() {
        _isAnalyzing = false;
      });
    }
  }

  // --- ENGINE 2: LOCAL OFFLINE TENSORFLOW LITE (Specialist Model for Tomato & Aloe Vera) ---
  Future<void> _identifyViaEdgeImpulse() async {
    if (_selectedImage == null) return;

    bool isTa = widget.language == 'ta';

    if (_interpreter == null) {
      setState(() {
        _identificationResult = isTa ? "உள்ளூர் மாதிரி கிடைக்கவில்லை." : "Local ML engine could not initialize.";
      });
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _identificationResult = "";
      _scientificNameResult = "";
      _confidenceScore = 0.0;
      _scanTypeDisplay = isTa ? "உள்ளூர் ஆஃப்லைன் AI" : "Local Offline AI";
    });

    try {
      Uint8List imageBytes = await _selectedImage!.readAsBytes();
      img.Image? decodedImage = img.decodeImage(imageBytes);

      if (decodedImage == null) {
        throw Exception("Could not decode image structure data matrix");
      }

      // 1. Resizing constraints to match input dimensions (96x96)
      img.Image resizedImage = img.copyResize(decodedImage, width: 96, height: 96);

      // 2. Allocate a flat Byte Buffer for structural memory performance safety
      // 1 batch * 96 width * 96 height * 3 color channels (RGB)
      var inputBuffer = Float32List(1 * 96 * 96 * 3);
      int bufferIndex = 0;

      for (int y = 0; y < 96; y++) {
        for (int x = 0; x < 96; x++) {
          final pixel = resizedImage.getPixel(x, y);

          // Normalized float conversion strategy matching typical Edge Impulse pipelines
          inputBuffer[bufferIndex++] = pixel.r / 255.0;
          inputBuffer[bufferIndex++] = pixel.g / 255.0;
          inputBuffer[bufferIndex++] = pixel.b / 255.0;
        }
      }

      // 3. Setup output matrix matching model classification count [1 row, 2 classes]
      var outputBuffer = List<double>.filled(2, 0).reshape([1, 2]);

      // 4. Run the structural tensor calculation engine safely
      _interpreter!.run(inputBuffer, outputBuffer);
      final List<double> classificationScores = List<double>.from(outputBuffer[0]);

      // 5. Detect optimal vector configurations
      int predictedIndex = classificationScores[0] > classificationScores[1] ? 0 : 1;
      double calculationConfidence = classificationScores[predictedIndex];

      // Auto-scale fractional confidence (e.g., 0.94 to 94.0%)
      if (calculationConfidence <= 1.0) {
        calculationConfidence *= 100.0;
      }

      String displayCommonName = "";
      String displayScientificName = "";

      if (predictedIndex == 0) {
        displayCommonName = isTa ? "தக்காளி (Tomato)" : "Tomato";
        displayScientificName = "Solanum lycopersicum";
      } else if (predictedIndex == 1) {
        displayCommonName = isTa ? "கற்றாழை (Aloe Vera)" : "Aloe Vera";
        displayScientificName = "Aloe barbadensis miller";
      } else {
        _setNoResultState();
        return;
      }

      setState(() {
        _identificationResult = displayCommonName;
        _scientificNameResult = displayScientificName;
        _confidenceScore = calculationConfidence;
      });

      String edgeLogPayload = jsonEncode({
        'actionType': 'Propagation',
        'details': isTa
            ? '$displayCommonName ($displayScientificName) (சிறப்பு ஸ்கேன் மூலம் கண்டறியப்பட்டது)'
            : '$displayCommonName ($displayScientificName) (Identified via Custom AI Scan)',
        'timestamp': DateTime.now().toIso8601String(),
      });

      try {
        await AppStorage.addToHistory(edgeLogPayload);
      } catch (dbError) {
        debugPrint("History cache skipped: $dbError");
      }

    } catch (e) {
      // PRINTS RAW ERROR IN LOG: Check this output in your IDE terminal if it still falls through
      debugPrint("⛔ Detailed ML Error Context: $e");
      setState(() {
        _identificationResult = isTa
            ? "உள்ளூர் செயலாக்க பிழை ஏற்பட்டது."
            : "Local processing error executing edge model metrics.";
      });
    } finally {
      setState(() {
        _isAnalyzing = false;
      });
    }
  }

  void _setNoResultState() {
    setState(() {
      _identificationResult = widget.language == 'ta'
          ? "தாவரத்தை அடையாளம் காண முடியவில்லை. தெளிவான படத்தை முயலவும்."
          : "Could not identify. Try a clearer close-up shot.";
      _scientificNameResult = "";
    });
  }

  // --- PERMISSION AND BOTTOM SHEET MODAL LAYOUTS ---
  Future<void> _handleImageInput(BuildContext context, {required bool useEdgeImpulse}) async {
    bool isTa = widget.language == 'ta';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) => _buildBottomSheetUI(isTa, useEdgeImpulse),
    );
  }

  Future<void> _verifyPermissionAndExecute(ImageSource source, bool useEdgeImpulse) async {
    bool isTa = widget.language == 'ta';
    Permission permission = (source == ImageSource.camera) ? Permission.camera : Permission.photos;

    PermissionStatus status = await permission.status;

    if (status.isPermanentlyDenied) {
      _showSettingsRedirectDialog();
      return;
    }

    if (status.isDenied) {
      status = await permission.request();
    }

    if (status.isGranted || status.isLimited) {
      try {
        final XFile? image = await _picker.pickImage(
          source: source,
          imageQuality: 85,
        );

        if (image != null) {
          setState(() {
            _selectedImage = File(image.path);
          });
          _showSnackBar(isTa ? "படம் வெற்றிகரமாக ஏற்றப்பட்டது!" : "Image loaded successfully!", isError: false);

          if (useEdgeImpulse) {
            _identifyViaEdgeImpulse();
          } else {
            _identifyPlantViaAPI();
          }
        }
      } catch (e) {
        _showSnackBar(isTa ? "படம் எடுப்பதில் பிழை ஏற்பட்டது" : "Error processing file data or operation aborted.", isError: true);
      }
    } else if (status.isPermanentlyDenied) {
      _showSettingsRedirectDialog();
    } else {
      _showSnackBar(isTa ? "அனுமதி மறுக்கப்பட்டது" : "Permission Denied by User", isError: true);
    }
  }

  void _showSettingsRedirectDialog() {
    bool isTa = widget.language == 'ta';
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            const Icon(Icons.settings_suggest_rounded, color: Color(0xFF0A3319), size: 28),
            const SizedBox(width: 12),
            Text(isTa ? "அனுமதி தேவை" : "Permission Required", style: const TextStyle(fontFamily: 'Serif', fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          isTa
              ? "பயன்பாட்டின் மூலம் தாவரங்களை ஸகேன் செய்ய அமைப்புகள் பக்கத்திற்குச் சென்று கேமரா/கேலரி அனுமதியை கைமுறையாக அனுமதிக்கவும்."
              : "This feature requires camera or photo gallery hardware access. Please switch on permissions within your device application management workspace settings.",
          style: const TextStyle(fontFamily: 'Sans-Serif', height: 1.4),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(isTa ? "ரத்துசெய்" : "Dismiss", style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold))
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A3319),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            onPressed: () async {
              Navigator.pop(context);
              await openAppSettings();
            },
            child: Text(isTa ? "அமைப்புகள்" : "Open Settings", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String text, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text, style: const TextStyle(fontFamily: 'Sans-Serif', fontWeight: FontWeight.w500)),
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
    Color brandGreen = isDark ? const Color(0xFF81C784) : const Color(0xFF0A3319);
    Color textDarkColor = isDark ? Colors.white : const Color(0xFF051A0D);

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
            icon: Icon(Icons.favorite_border_rounded, color: brandGreen, size: 26),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdScreen(language: widget.language)));
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 140),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInteractiveSearchBar(isTa),
            const SizedBox(height: 24),

            if (_selectedImage != null) ...[
              Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardBgColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: brandGreen.withOpacity(0.3), width: 1.5),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.file(_selectedImage!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),
            ],

            if (_isAnalyzing) ...[
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Column(
                    children: [
                      CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(brandGreen)),
                      const SizedBox(height: 12),
                      Text(
                        "$_scanTypeDisplay...",
                        style: TextStyle(fontStyle: FontStyle.italic, color: textDarkColor, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            if (!_isAnalyzing && _identificationResult.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF192B1F) : const Color(0xFFEAF5EE),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: brandGreen.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isTa ? "கண்டறியப்பட்ட முடிவு:" : "Top Match Identified:",
                      style: TextStyle(fontWeight: FontWeight.bold, color: brandGreen, fontSize: 13, fontFamily: 'Sans-Serif'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _identificationResult,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textDarkColor, fontFamily: 'Serif'),
                    ),
                    if (_scientificNameResult.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        isTa ? "அறிவியல் பெயர்:" : "Scientific Name:",
                        style: TextStyle(fontWeight: FontWeight.bold, color: brandGreen.withOpacity(0.8), fontSize: 11, fontFamily: 'Sans-Serif'),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _scientificNameResult,
                        style: TextStyle(
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                          color: textDarkColor.withOpacity(0.85),
                          fontFamily: 'Serif',
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      "${isTa ? "துல்லியம்" : "Confidence Match"}: ${_confidenceScore.toStringAsFixed(1)}%",
                      style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            _buildSectionHeader(isTa ? "உலகளாவிய தாவரக் கருவி" : "Global Plant Tool", textDarkColor),
            const SizedBox(height: 16),
            _buildPremiumCard(
              title: isTa ? "தாவர அடையாளங்காட்டி" : "Plant Identifier",
              subtitle: isTa ? "அனைத்து தாவர வகைகளையும் கண்டறியவும் (ஆன்லைன் API)" : "Scan and identify all global plant species (Online API)",
              icon: Icons.center_focus_strong_rounded,
              bgColor: isDark ? const Color(0xFF1E6B38) : const Color(0xFF194D2B),
              textColor: Colors.white,
              onTap: () {
                _handleImageInput(context, useEdgeImpulse: false);
              },
            ),
            const SizedBox(height: 32),
            _buildSectionHeader(isTa ? "சிறப்புப் பரிந்துரைக்கப்பட்ட மாதிரி" : "Specially Recommended Model", textDarkColor),
            const SizedBox(height: 16),
            _buildPremiumCard(
              title: isTa ? "உள்ளூர் சிறப்பு ஸ்கேன்" : "Local Specialist Scan",
              subtitle: isTa ? "தக்காளி மற்றும் கற்றாழை மட்டும் (100% ஆஃப்லைன் AI)" : "Tomato & Aloe Vera Only (100% Offline ML Model)",
              icon: Icons.qr_code_scanner_rounded,
              bgColor: isDark ? const Color(0xFF10361E) : const Color(0xFF0A3319),
              textColor: Colors.white,
              onTap: () {
                _handleImageInput(context, useEdgeImpulse: true);
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildSafeBottomNavigationBar(isTa),
      floatingActionButton: FloatingActionButton(
        elevation: 6,
        backgroundColor: const Color(0xFF0A3319),
        shape: const CircleBorder(),
        child: const Icon(Icons.photo_camera_rounded, color: Colors.white, size: 28),
        onPressed: () => _handleImageInput(context, useEdgeImpulse: false),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildInteractiveSearchBar(bool isTa) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color searchBgColor = isDark ? const Color(0xFF1A241E) : const Color(0xFFEAF2EC);

    return Container(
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
        readOnly: true,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ThirdScreen(language: widget.language)),
          );
        },
        style: TextStyle(fontFamily: 'Sans-Serif', fontSize: 16, color: isDark ? Colors.white : Colors.black87),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search_rounded, color: isDark ? const Color(0xFF72937D) : const Color(0xFF436B53), size: 24),
          hintText: isTa ? "தாவரங்கள், மரங்கள், பூக்களைத் தேடுங்கள்..." : "Search plants, trees, flowers...",
          hintStyle: TextStyle(color: isDark ? const Color(0xFF53735F) : const Color(0xFF759480), fontSize: 15, fontFamily: 'Sans-Serif'),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color textColor) {
    return Text(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: textColor, fontFamily: 'Serif'),
    );
  }

  Widget _buildPremiumCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.3) : const Color(0xFF0A3319).withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 24),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(color: textColor, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Serif')),
                      const SizedBox(height: 6),
                      Text(subtitle, style: TextStyle(color: textColor.withOpacity(0.85), fontSize: 13, fontFamily: 'Sans-Serif', height: 1.3)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
                  child: Icon(icon, color: textColor, size: 30),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheetUI(bool isTa, bool useEdgeImpulse) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F1411) : Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(10))),
          const SizedBox(height: 24),
          Text(isTa ? "தாவரங்களைத் தேர்ந்தெடுக்கவும்" : "Add Plant", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Serif', color: isDark ? Colors.white : const Color(0xFF0A3319))),
          const SizedBox(height: 24),
          _buildSelectorRowTile(Icons.camera_alt_rounded, isTa ? "கேமரா வழியாக படம் எடுக்கவும்" : "Take a Photo", isTa ? "மரங்கள், தாவரங்களை அடையாளம் காணுங்கள்" : "Identify trees, plants etc.", () => _verifyPermissionAndExecute(ImageSource.camera, useEdgeImpulse)),
          const Divider(height: 24, thickness: 0.6),
          _buildSelectorRowTile(Icons.image_rounded, isTa ? "கேலரியில் இருந்து தேர்ந்தெடுக்கவும்" : "Choose from Gallery", isTa ? "தாவரப் படத்தை இங்கே பதிவேற்றவும்" : "Upload plants picture", () => _verifyPermissionAndExecute(ImageSource.gallery, useEdgeImpulse)),
        ],
      ),
    );
  }

  Widget _buildSelectorRowTile(IconData icon, String title, String subtitle, VoidCallback action) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        action();
      },
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Row(
          children: [
            Icon(icon, size: 28, color: isDark ? const Color(0xFFA5D6A7) : const Color(0xFF0A3319)),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF0A3319), fontSize: 16, fontFamily: 'Sans-Serif')),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12, fontFamily: 'Sans-Serif')),
                ],
              ),
            ),
          ],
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
      child: Container(
        padding: EdgeInsets.zero,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(child: _buildNavigationItem(Icons.grid_view_rounded, isTa ? "இல்லம்" : "Home", 0, isHome: true)),
            Expanded(child: _buildNavigationItem(Icons.format_list_bulleted_rounded, isTa ? "வகைகள்" : "Categories", 1)),
            const SizedBox(width: 48),
            Expanded(child: _buildNavigationItem(Icons.history_toggle_off_rounded, isTa ? "வரலாறு" : "History", 2)),
            Expanded(child: _buildNavigationItem(Icons.settings_rounded, isTa ? "அமைப்புகள்" : "Settings", 3)),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationItem(IconData icon, String label, int index, {bool isHome = false}) {
    bool isSelected = _selectedIndex == index;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (isHome) {
            setState(() => _selectedIndex = 0);
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ThirdScreen(language: widget.language)),
            );
          } else if (index == 2) {
            setState(() => _selectedIndex = 2);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)),
            ).then((_) {
              setState(() => _selectedIndex = 0);
            });
          } else if (index == 3) {
            _showSnackBar("Settings menu context active", isError: false);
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
                _buildDrawerItem(Icons.grid_view_rounded, const Color(0xFF0A3319), isTa ? "இல்லம்" : "Home Dashboard", () {
                  Navigator.pop(context);
                }),
                _buildDrawerItem(Icons.favorite_rounded, Colors.redAccent, isTa ? "விருப்பமான தாவரங்கள்" : "Favorite Plants", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdScreen(language: widget.language)));
                }),
                _buildDrawerItem(Icons.access_time_filled_rounded, const Color(0xFF0A3319), isTa ? "வரலாறு" : "History", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(language: widget.language)));
                }),
                _buildDrawerItem(Icons.dns_rounded, const Color(0xFF0A3319), isTa ? "வகைகள்" : "Categories", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdScreen(language: widget.language)));
                }),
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
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        title,
        style: TextStyle(
          color: isDark ? Colors.white.withOpacity(0.85) : Colors.black87,
          fontWeight: FontWeight.w600,
          fontFamily: 'Sans-Serif',
        ),
      ),
      onTap: onTap,
    );
  }
}