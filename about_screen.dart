import 'package:flutter/material.dart';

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
          title: Text(isTa ? "செயலி பற்றி" : "About App",
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: const Color(0xFF1B5E20),
          iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(
                isTa ? "தாவர பெருக்கம் பற்றி" : "About Plant Propagation"),
            Text(
              isTa
                  ? "தோட்டம் வளர்ப்பது ஒரு ஆடம்பரமாக இருக்கக்கூடாது, இயற்கை என்பது ஒரு மர்மமாக இருக்கக்கூடாது என்ற எளிய நம்பிக்கையிலிருந்து 'தாவர பெருக்கம்' பிறந்தது. உங்கள் தாவரங்களை பெருக்குவதற்கான குறுக்கு வழிகளை உங்களுக்கு வழங்குவதற்காக, கடினமான பாடப்புத்தகங்கள் மற்றும் குழப்பமான கலைச்சொற்களை நாங்கள் நீக்கிவிட்டோம்."
                  : "Plant Propagation was born from a simple belief: Gardening shouldn't be a luxury, and nature shouldn't be a mystery. We have stripped away the dense textbooks and confusing jargon to give you the 'short-cuts' to multiplying your plants.",
              style: TextStyle(
                  fontSize: 16, height: 1.5, color: isDark ? Colors.white70 : Colors.black87),
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "யாருக்கானது இது?" : "Who Is This For?"),
            _bulletItem(isTa
                ? "மாணவர்கள்: உங்கள் ஆர்வத்தை ஒரு எதிர்கால வணிகமாக மாற்றவும். புதிய பசுமை ஸ்டார்ட்-அப் யோசனைகளைத் தூண்டுவதற்கு வளர்ச்சியின் அறிவியலைக் கற்றுக் கொள்ளுங்கள்."
                : "Students: Turn your curiosity into a future business. Learn the science of growth to spark new green startup ideas.", isDark),
            _bulletItem(isTa
                ? "இல்லத்தரசிகள்: உங்கள் வீட்டையும் அமைதியான படிக்கட்டுகளையும் மாற்றியமைக்கவும். உங்கள் குடும்பத்திற்காக புதினா மற்றும் மல்லி போன்ற சமையலறை கழிவுகளைப் பயன்படுத்தி புதிய, ஆர்கானிக் கீரைகளை வளர்க்கவும்."
                : "Homemakers: Transform your home and quiet staircases. Use kitchen scraps like mint and coriander to grow fresh, organic greens for your family.", isDark),
            _bulletItem(isTa
                ? "நகரவாசிகள்: சிறிய இடங்கள், பால்கனி தோட்டங்கள் அல்லது ஒவ்வொரு அங்குல பசுமையையும் அதிகரிக்க விரும்பும் 'படிக்கட்டுத் தோட்டங்களைக்' கொண்டவர்களுக்கு இது மிகச்சிறந்தது."
                : "Urban Dwellers: Perfect for those with small spaces, balcony gardens, or 'Staircase Gardens' who want to maximize every inch of green.", isDark),
            _bulletItem(isTa
                ? "ஆரம்பநிலையாளர்கள்: மன அழுத்தத்தைக் குறைக்க விரும்பும் எவருக்கும். நீங்கள் இதற்கு முன் ஒரு செடியைக் கூட வளர்க்கவில்லை என்றால், தொடங்குவதற்கு இது உங்கள் பாதுகாப்பான இடமாகும்."
                : "Beginners: For anyone looking to reduce stress. If you’ve never grown a plant before, this is your safe place to start.", isDark),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எங்கள் அணுகுமுறை" : "Our Approach"),
            _bulletItem(isTa
                ? "நீண்ட, சலிப்பான கையேடுகளுக்குப் பதிலாக, உயிர் எங்கு தொடங்குகிறது என்பதைத் துல்லியமாகக் காட்டும் குறுகிய 'விஷுவல் விஸ்பர்ஸ்' (Visual Whispers) மூலம் மாற்றுகிறோம்."
                : "We replace long, boring manuals with short 'Visual Whispers' that show you exactly where life begins.", isDark),
            _bulletItem(isTa
                ? "ஆர்வத்தால் தூண்டப்பட்ட கற்றல்: ஒரு பரிசோதனையைத் தூண்டுவதற்குத் தேவையானவற்றை மட்டும் நாங்கள் உங்களுக்குக் காட்டுகிறோம். இது ஒரு உயிரியல் பாடம் அல்ல; இது உங்கள் வீட்டை ஓர் ஆய்வுக்கூடமாக மாற்றும் ஒரு அனுபவம்."
                : "Curiosity-Driven Learning: We show you just enough to spark an experiment. It’s not a biology lesson; it’s a hands-on adventure that turns your home into a laboratory of life.", isDark),
            _bulletItem(isTa
                ? "ஓர் அங்குல விதி: மிகச்சிறிய சமையலறை கழிவு அல்லது தண்டு துண்டுகளை ஒரு முழுச் செடியாக மாற்றும் கலையில் தேர்ச்சி பெறுங்கள். உங்களிடம் ஒரு அங்குல பசுமை இருந்தால், உங்களிடம் ஒரு தோட்டம் இருக்கிறது."
                : "The 'One-Inch' Rule: Master the art of turning the smallest kitchen scrap or stem cutting into a full-grown plant. If you have an inch of green, you have a garden.", isDark),
            _bulletItem(isTa
                ? "மன அழுத்தமற்ற வளர்ச்சி: உங்கள் 'அமைதியான இடமாக' வடிவமைக்கப்பட்டுள்ள எங்கள் முறைகள், தவறு செய்து விடுவோமோ என்ற பயத்தை விட முதல் வேரின் மகிழ்ச்சியில் கவனம் செலுத்துகின்றன."
                : "Stress-Free Growth: Designed to be your 'quiet space,' our methods focus on the joy of the very first root rather than the fear of making a mistake.", isDark),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எது சாத்தியம்?" : "What is Possible"),
            Text(
              isTa
                  ? "மற்ற செயலிகள் உங்கள் செடியில் என்ன தவறு என்பதில் கவனம் செலுத்தும் போது, தாவர பெருக்கம் எது சாத்தியம் என்பதில் கவனம் செலுத்துகிறது. நீங்களே முயற்சி செய்யத் தயாராகும் வரை 'சரியான வெட்டு'  முறையை மீண்டும் மீண்டும் காட்டும் எளிய வீடியோக்களை நாங்கள் பயன்படுத்துகிறோம்."
                  : "While other apps focus on what is wrong with your plant, Plant Propagation focuses on what is possible. We use simple, looped visuals showing you the 'perfect cut' over and over until you’re ready to try it yourself.",
              style: TextStyle(fontSize: 16, height: 1.5, color: isDark ? Colors.white70 : Colors.black87),
            ),
            const SizedBox(height: 25),
            _sectionHeader(isTa ? "எமது தொலைநோக்கு" : "Our Vision"),
            Text(
              isTa
                  ? "சாதாரண மக்களை தன்னம்பிக்கை கொண்ட வளர்ப்பாளர்களாக மாற்றுவதே எங்கள் குறிக்கோள். ஒவ்வொரு ஜன்னல் ஓரமும் ஒரு வகுப்பறையாகவும், ஒவ்வொரு மாணவரும் ஒரு சிறு இலையிலிருந்து ஒரு தொழிலை உருவாக்கத் தெரிந்தவராகவும் இருக்கும் உலகத்தை நாங்கள் கற்பனை செய்கிறோம்."
                  : "Our goal is to turn 'normal people' into confident growers. We envision a world where every windowsill is a classroom and every student knows how to build a business from a single leaf.",
              style: TextStyle(fontSize: 16, height: 1.5, color: isDark ? Colors.white70 : Colors.black87),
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
                    color: Color(0xFF2E7D32)),
              ),
            ),
            const SizedBox(height: 40),
            const Divider(),
            const SizedBox(height: 20),
            _sectionHeader(
                isTa ? "வழிகாட்டிகள் மற்றும் உருவாக்குநர்கள்" : "Experts & Developers"),
            _buildExpertCard(
                isTa ? "முனைவர் எஸ். ஸ்ரீதேவி" : "Dr. S. Sridevy",
                isTa
                    ? "பேராசிரியர் (கணினி அறிவியல்) மற்றும் துறைத் தலைவர், தாவர மூலக்கூறு உயிரியல் மற்றும் உயிர் தகவலியல் துறை"
                    : "Professor (computer science) and Professor of Department of Plant Molecular Biology and Bioinformatics",
                isTa
                    ? "தாவர மூலக்கூறு உயிரியல் மற்றும் உயிரிதொழில்நுட்ப மையம், தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                    : "Centre for Plant Molecular Biology and Biotechnology, Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
                "sridevys@gmail.com", isDark),
            const SizedBox(height: 16),
            _buildExpertCard(
                isTa ? "திவ்யா ஜெ" : "Divya J",
                isTa
                    ? "இளம் அறிவியல் (வேளாண் தகவல் தொழில்நுட்பம்)"
                    : "B.Tech(Agricultural Information Technology)",
                isTa
                    ? "வேளாண் பொறியியல் கல்லூரி மற்றும் ஆராய்ச்சி நிறுவனம், தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                    : "Agricultural Engineering College and Research Institute, Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
                "divya.ait.2023@tnau.ac.in", isDark),
            const SizedBox(height: 16),
            _buildExpertCard(
                isTa ? "தேவிஸ்ரீ ரா" : "Devisri R",
                isTa
                    ? "இளம் அறிவியல் (வேளாண் தகவல் தொழில்நுட்பம்)"
                    : "B.Tech(Agricultural Information Technology)",
                isTa
                    ? "வேளாண் பொறியியல் கல்லூரி மற்றும் ஆராய்ச்சி நிறுவனம்,  தமிழ்நாடு வேளாண்மைப் பல்கலைக்கழகம், கோயம்புத்தூர், தமிழ்நாடு, இந்தியா - 641003"
                    : "Agricultural Engineering College and Research Institute,  Tamil Nadu Agricultural University, Coimbatore, Tamil Nadu, India - 641003",
                "devisri.ait.2023@tnau.ac.in", isDark),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(title,
          style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B5E20))),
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
              child: Text(text,
                  style: TextStyle(fontSize: 15, height: 1.4, color: isDark ? Colors.white70 : Colors.black87))),
        ],
      ),
    );
  }

  Widget _buildExpertCard(
      String name, String role, String institution, String email, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E2622) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10)
          ],
          border: Border.all(color: Colors.green.withOpacity(0.2))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32))),
          const SizedBox(height: 4),
          Text(role,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white70 : Colors.black87)),
          const SizedBox(height: 6),
          Text(institution,
              style: TextStyle(
                  fontSize: 13, color: isDark ? Colors.white54 : Colors.black54, height: 1.4)),
          const SizedBox(height: 12),
          Text(email,
              style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1B5E20),
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}