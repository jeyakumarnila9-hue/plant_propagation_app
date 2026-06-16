import 'package:flutter/material.dart';
import 'dart:math';

// --- SYSTEM ENGINE TYPES ---
enum StepType { textLesson, gameTapTarget, gameSequence, gameBinaryCheck, mcqQuiz }
enum MascotMood { happy, curious, proud }

class LocalizedString {
  final String en;
  final String ta;
  const LocalizedString({required this.en, required this.ta});
}

class LessonStep {
  final String title;
  final LocalizedString propexSays;
  final StepType type;
  final List<LocalizedString>? contentItems;
  final List<LocalizedString>? badContentItems;
  final List<LocalizedString>? quizOptions;
  final int? correctQuizIndex;
  final String? localImageName;

  const LessonStep({
    required this.title,
    required this.propexSays,
    required this.type,
    this.contentItems,
    this.badContentItems,
    this.quizOptions,
    this.correctQuizIndex,
    this.localImageName,
  });
}

// --- DYNAMIC TRANSLATION DATA REPOSITORY ---
class RiceContentRepository {
  static const List<LessonStep> steps = [
    LessonStep(
      title: "Lesson 1",
      propexSays: LocalizedString(
          en: "Hello Learner! Welcome to our green laboratory. Today we will learn how farmers grow rice plants.",
          ta: "வணக்கம் மாணவரே! நமது பசுமை ஆய்வகத்திற்கு உங்களை வரவேற்கிறோம். இன்று விவசாயிகள் எவ்வாறு நெற்பயிர்களை வளர்க்கிறார்கள் என்பதை கற்றுக்கொள்வோம்."
      ),
      type: StepType.textLesson,
      localImageName: "rice_field.jpg",
    ),
    LessonStep(
      title: "Lesson 2",
      propexSays: LocalizedString(
          en: "Unlike mango or rose, rice is usually propagated by seeds.",
          ta: "மாம்பழம் அல்லது ரோஜாவைப் போலல்லாமல், நெல் பொதுவாக விதைகள் மூலமே இனப்பெருக்கம் செய்யப்படுகிறது."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Easy", ta: "எளிதானது"),
        LocalizedString(en: "Low cost", ta: "குறைந்த செலவு"),
        LocalizedString(en: "High germination", ta: "அதிக முளைப்புத்திறன்"),
        LocalizedString(en: "Suitable for large fields", ta: "பெரிய வயல்களுக்கு ஏற்றது"),
        LocalizedString(en: "Produces healthy seedlings", ta: "ஆரோக்கியமான நாற்றுகளை உருவாக்குகிறது"),
      ],
    ),
    LessonStep(
      title: "Lesson 3",
      propexSays: LocalizedString(
          en: "Rice has a soft stem and a short life cycle.",
          ta: "நெற்பயிர் மென்மையான தண்டுகளையும் குறுகிய ஆயுட்காலத்தையும் கொண்டது."
      ),
      type: StepType.textLesson,
      contentItems: [LocalizedString(en: "🌟 Seeds are the best option.", ta: "🌟 விதைகளே சிறந்த வழிமுறை.")],
      badContentItems: [
        LocalizedString(en: "Grafting is not practical", ta: "ஒட்டுக்கட்டுதல் நடைமுறைக்கு சாத்தியமற்றது"),
        LocalizedString(en: "Stem cutting is not economical", ta: "தண்டு வெட்டுதல் சிக்கனமானது அல்ல"),
        LocalizedString(en: "Layering is unnecessary", ta: "பதியம் போடுதல் தேவையற்றது"),
      ],
    ),
    LessonStep(
      title: "Lesson 4",
      propexSays: LocalizedString(
          en: "A rice seed contains a baby plant and stored food.",
          ta: "நெல் விதையில் ஒரு சிறிய தாவரமும் சேமிக்கப்பட்ட உணவும் உள்ளன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "🌱 Embryo (baby plant)", ta: "🌱 கரு (இளந்தாவரம்)"),
        LocalizedString(en: "🍚 Endosperm (food reserve)", ta: "🍚 முளைசூழ் தசை (உணவுச் சேமிப்பு)"),
        LocalizedString(en: "🛡️ Seed coat (protection)", ta: "🛡️ விதைத் உறை (பாதுகாப்பு)"),
      ],
      localImageName: "rice_grain_structure.jpg",
    ),
    LessonStep(
      title: "Lesson 5",
      propexSays: LocalizedString(
          en: "Good seeds produce healthy plants.",
          ta: "நல்ல தரமான விதைகள் ஆரோக்கியமான தாவரங்களை உருவாக்குகின்றன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Certified seeds", ta: "சான்றளிக்கப்பட்ட விதைகள்"),
        LocalizedString(en: "Mature seeds", ta: "முதிர்ந்த விதைகள்"),
        LocalizedString(en: "Disease-free seeds", ta: "நோயற்ற விதைகள்"),
        LocalizedString(en: "Uniform seeds", ta: "ஒரே சீரான விதைகள்"),
      ],
      badContentItems: [
        LocalizedString(en: "Broken seeds", ta: "உடைந்த விதைகள்"),
        LocalizedString(en: "Insect-damaged seeds", ta: "பூச்சிகளால் சேதமடைந்த விதைகள்"),
        LocalizedString(en: "Discolored seeds", ta: "நிறம் மாறிய விதைகள்"),
      ],
    ),
    LessonStep(
      title: "Lesson 6",
      propexSays: LocalizedString(
          en: "Farmers use a simple salt water trick to identify good seeds.",
          ta: "விவசாயிகள் நல்ல விதைகளை கண்டறிய எளிய உப்பு நீர் முறையைப் பயன்படுத்துகின்றனர்."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Mix salt in water.", ta: "நீரில் உப்பைக் கலக்கவும்."),
        LocalizedString(en: "Add seeds.", ta: "விதைகளைச் சேர்க்கவும்."),
        LocalizedString(en: "Healthy seeds sink.", ta: "ஆரோக்கியமான விதைகள் மூழ்கும்."),
        LocalizedString(en: "Poor seeds float.", ta: "தரம் குறைந்த விதைகள் மிதக்கும்."),
      ],
      localImageName: "floating_vs_sinking.jpg",
    ),
    LessonStep(
      title: "Lesson 7",
      propexSays: LocalizedString(
          en: "Rice loves warm and humid conditions.",
          ta: "நெற்பயிர் வெப்பமான மற்றும் ஈரப்பதமான சூழ்நிலையை விரும்புகிறது."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "🌡️ Temperature: 20°C–35°C", ta: "🌡️ வெப்பநிலை: 20°C–35°C"),
        LocalizedString(en: "☀️ Sunlight: Full sunlight", ta: "☀️ சூரிய ஒளி: முழுமையான சூரிய ஒளி"),
        LocalizedString(en: "💧 Water: Abundant water supply", ta: "💧 நீர்: தாராளமான நீர் இருப்பு"),
      ],
    ),
    LessonStep(
      title: "Lesson 8",
      propexSays: LocalizedString(
          en: "Rice grows best in soils that can hold water.",
          ta: "நீரைத் தேக்கி வைக்கக்கூடிய மண்ணில் நெல் சிறப்பாக வளரும்."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Clay soil", ta: "களிமண்"),
        LocalizedString(en: "Clay loam soil", ta: "களிமண் கலந்த வண்டல் மண்"),
        LocalizedString(en: "Silty clay soil", ta: "பண்டல் களிமண்"),
        LocalizedString(en: "pH: 6.0–7.5", ta: "கார அமிலத்தன்மை (pH): 6.0–7.5"),
      ],
    ),
    LessonStep(
      title: "Lesson 9",
      propexSays: LocalizedString(
          en: "Before sowing, seeds are soaked.",
          ta: "விதைப்பதற்கு முன், விதைகள் தண்ணீரில் ஊறவைக்கப்படுகின்றன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Soak seeds for 24 hours.", ta: "விதைகளை 24 மணி நேரம் ஊற வைக்கவும்."),
        LocalizedString(en: "Drain water.", ta: "தண்ணீரை வடிகட்டவும்."),
        LocalizedString(en: "Incubate for 24–48 hours.", ta: "24-48 மணி நேரம் ஈரப்பதத்தில் வைக்கவும்."),
        LocalizedString(en: "Seeds start sprouting.", ta: "விதைகள் முளைக்கத் தொடங்கும்."),
      ],
      localImageName: "sprouted_seeds.jpg",
    ),
    LessonStep(
      title: "Lesson 10",
      propexSays: LocalizedString(
          en: "Rice seedlings are usually raised in a nursery first.",
          ta: "நெல் நாற்றுகள் பொதுவாக முதலில் நாற்றங்காலில் வளர்க்கப்படுகின்றன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Better management", ta: "சிறந்த மேலாண்மை"),
        LocalizedString(en: "Strong seedlings", ta: "வலிமையான நாற்றுகள்"),
        LocalizedString(en: "Uniform growth", ta: "சீரான வளர்ச்சி"),
      ],
    ),
    LessonStep(
      title: "Lesson 11",
      propexSays: LocalizedString(
          en: "Spread the sprouted seeds evenly.",
          ta: "முளைத்த விதைகளை நாற்றங்காலில் சமமாகத் தூவ வேண்டும்."
      ),
      type: StepType.textLesson,
      localImageName: "rice_nursery.jpg",
    ),
    LessonStep(
      title: "Lesson 12",
      propexSays: LocalizedString(
          en: "After sowing, seedlings begin to emerge.",
          ta: "விதைத்த பிறகு, இளம் நாற்றுகள் வெளிவரத் தொடங்குகின்றன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "🌱 Day 3–5: Germination", ta: "🌱 நாள் 3–5: முளைப்பு"),
        LocalizedString(en: "🌱 Day 7–10: Young seedlings", ta: "🌱 நாள் 7–10: இளம் நாற்றுகள்"),
        LocalizedString(en: "🌱 Day 20–25: Ready for transplanting", ta: "🌱 நாள் 20–25: நடவு செய்ய தயார்"),
      ],
    ),
    LessonStep(
      title: "Lesson 13",
      propexSays: LocalizedString(
          en: "Healthy seedlings are moved to the main field.",
          ta: "ஆரோக்கியமான நாற்றுகள் பிரதான வயலுக்கு மாற்றப்படுகின்றன."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Uproot seedlings carefully.", ta: "நாற்றுகளை கவனமாகப் பிடுங்கவும்."),
        LocalizedString(en: "Prepare puddled field.", ta: "சேற்று வயலைத் தயார் செய்யவும்."),
        LocalizedString(en: "Plant seedlings.", ta: "நாற்றுகளை நடவு செய்யவும்."),
      ],
      localImageName: "rice_transplanting.jpg",
    ),
    LessonStep(
      title: "Lesson 14",
      propexSays: LocalizedString(
          en: "Young rice plants need care.",
          ta: "இளம் நெற்பயிர்களுக்கு முறையான பராமரிப்பு தேவை."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "💧 Water management", ta: "💧 நீர் மேலாண்மை"),
        LocalizedString(en: "🌿 Weed control", ta: "🌿 களைக் கட்டுப்பாடு"),
        LocalizedString(en: "🧪 Fertilizer application", ta: "🧪 உர மேலாண்மை"),
        LocalizedString(en: "🐛 Pest monitoring", ta: "🐛 பூச்சி கண்காணிப்பு"),
      ],
    ),
    LessonStep(
      title: "Lesson 15",
      propexSays: LocalizedString(
          en: "Healthy rice plants show these signs.",
          ta: "ஆரோக்கியமான நெற்பயிர்கள் இந்த அறிகுறிகளைக் காட்டும்."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "Green leaves", ta: "பச்சை இலைகள்"),
        LocalizedString(en: "Strong tillers", ta: "வலிமையான தூர் வெடித்தல்"),
        LocalizedString(en: "Uniform growth", ta: "சீரான வளர்ச்சி"),
        LocalizedString(en: "Healthy roots", ta: "ஆரோக்கியமான வேர்கள்"),
      ],
    ),
    LessonStep(
      title: "Lesson 16",
      propexSays: LocalizedString(
          en: "Keep an eye open to flag these bad conditions instantly.",
          ta: "இந்த மோசமான நிலைகளை உடனடியாகக் கண்டறிய விழிப்புடன் இருங்கள்."
      ),
      type: StepType.textLesson,
      badContentItems: [
        LocalizedString(en: "Yellow leaves", ta: "மஞ்சள் நிற இலைகள்"),
        LocalizedString(en: "Poor germination", ta: "குறைந்த முளைப்புத்திறன்"),
        LocalizedString(en: "Patchy growth", ta: "ஆங்காங்கே சீரற்ற வளர்ச்சி"),
        LocalizedString(en: "Stunted seedlings", ta: "வளர்ச்சி குன்றிய நாற்றுகள்"),
      ],
    ),
    LessonStep(
      title: "Lesson 17",
      propexSays: LocalizedString(
          en: "Many beginners make these mistakes.",
          ta: "தொடக்க காலத்தில் பலர் இந்தத் தவறுகளைச் செய்கிறார்கள்."
      ),
      type: StepType.textLesson,
      badContentItems: [
        LocalizedString(en: "Poor quality seeds", ta: "தரம் குறைந்த விதைகள்"),
        LocalizedString(en: "Deep sowing", ta: "ஆழமாக விதைத்தல்"),
        LocalizedString(en: "Excess water during germination", ta: "முளைக்கும் போது அதிகப்படியான நீர்"),
        LocalizedString(en: "Lack of sunlight", ta: "சூரிய ஒளி பற்றாக்குறை"),
        LocalizedString(en: "Delayed transplanting", ta: "தாமதமான நடவு முறை"),
      ],
    ),
    LessonStep(
      title: "Lesson 18",
      propexSays: LocalizedString(
          en: "Good quality rice seeds can achieve very high germination.",
          ta: "நல்ல தரமான நெல் விதைகள் மிக உயர்ந்த முளைப்பு விகிதத்தை அடைய முடியும்."
      ),
      type: StepType.textLesson,
      contentItems: [
        LocalizedString(en: "📈 Germination Rate: 85–98%", ta: "📈 முளைப்பு விகிதம்: 85–98%"),
        LocalizedString(en: "📈 Field Establishment: 80–95%", ta: "📈 வயல் நிலைபெறுதல்: 80–95%"),
        LocalizedString(en: "🌟 Rice is the staple food for more than half of the world's population.", ta: "🌟 உலகின் பாதிக்கும் மேற்பட்ட மக்கள் தொகையின் முக்கிய உணவு அரிசியாகும்."),
        LocalizedString(en: "🌟 A single rice plant can produce many tillers, increasing grain yield.", ta: "🌟 ஒரு நெற்பயிர் பல தூர்களை உருவாக்கி, மகசூலை அதிகரிக்கும்."),
        LocalizedString(en: "🌟 India is one of the largest rice-producing countries in the world.", ta: "🌟 உலகிலேயே அதிக அளவில் நெல் உற்பத்தி செய்யும் நாடுகளில் இந்தியாவும் ஒன்று."),
      ],
    ),

    // --- MINI GAMES ---
    LessonStep(
      title: "Mini Game 1",
      propexSays: LocalizedString(
          en: "Tap the Good Seed to secure points!",
          ta: "புள்ளிகளைப் பெற நல்ல விதையைத் தேர்ந்தெடுக்கவும்!"
      ),
      type: StepType.gameTapTarget,
      contentItems: [
        LocalizedString(en: "🔴 Broken seed", ta: "🔴 உடைந்த விதை"),
        LocalizedString(en: "🟢 Healthy seed", ta: "🟢 ஆரோக்கியமான விதை"),
      ],
    ),
    LessonStep(
      title: "Mini Game 2",
      propexSays: LocalizedString(
          en: "Arrange the Steps in the correct order:",
          ta: "படிநிலைகளை சரியான வரிசையில் ஒழுங்குபடுத்தவும்:"
      ),
      type: StepType.gameSequence,
      contentItems: [
        LocalizedString(en: "Soak Seeds", ta: "விதைகளை ஊறவைத்தல்"),
        LocalizedString(en: "Germinate", ta: "முளைக்கவைத்தல்"),
        LocalizedString(en: "Nursery", ta: "நாற்றங்கால் வளர்ப்பு"),
        LocalizedString(en: "Transplant", ta: "நாற்று நடுதல்"),
      ],
    ),
    LessonStep(
      title: "Mini Game 3",
      propexSays: LocalizedString(
          en: "Run a field diagnostic check. Good or Bad?",
          ta: "வயல் பரிசோதனை சோதனை. நல்லதா கெட்டதா?"
      ),
      type: StepType.gameBinaryCheck,
      contentItems: [
        LocalizedString(en: "✅ Healthy seedling", ta: "✅ ஆரோக்கியமான நாற்று"),
        LocalizedString(en: "❌ Yellow seedling", ta: "❌ மஞ்சள் நாற்று"),
      ],
    ),

    // --- FINAL QUIZZES ---
    LessonStep(
      title: "Final Quiz: Q1",
      propexSays: LocalizedString(
          en: "Why is seed propagation preferred in rice?",
          ta: "நெல்லில் விதை மூலமான இனப்பெருக்கம் ஏன் விரும்பப்படுகிறது?"
      ),
      type: StepType.mcqQuiz,
      quizOptions: [
        LocalizedString(en: "Easy and economical", ta: "எளிதானது மற்றும் சிக்கனமானது"),
        LocalizedString(en: "Faster grafting", ta: "வேகமான ஒட்டுக்கட்டுதல்"),
        LocalizedString(en: "Better layering", ta: "சிறந்த பதியம் போடுதல்"),
        LocalizedString(en: "More pruning", ta: "அதிக கவாத்து செய்தல்"),
      ],
      correctQuizIndex: 0,
    ),
    LessonStep(
      title: "Final Quiz: Q2",
      propexSays: LocalizedString(
          en: "Which propagation method is commonly used for rice?",
          ta: "நெற்பயிருக்கு பொதுவாக எந்த இனப்பெருக்க முறை பயன்படுத்தப்படுகிறது?"
      ),
      type: StepType.mcqQuiz,
      quizOptions: [
        LocalizedString(en: "Grafting", ta: "ஒட்டுக்கட்டுதல்"),
        LocalizedString(en: "Layering", ta: "பதியம் போடுதல்"),
        LocalizedString(en: "Seed", ta: "விதை"),
        LocalizedString(en: "Cutting", ta: "தண்டு வெட்டுதல்"),
      ],
      correctQuizIndex: 2,
    ),
    LessonStep(
      title: "Final Quiz: Q3",
      propexSays: LocalizedString(
          en: "What happens in the salt water test?",
          ta: "உப்பு நீர் பரிசோதனையில் என்ன நிகழ்கிறது?"
      ),
      type: StepType.mcqQuiz,
      quizOptions: [
        LocalizedString(en: "Good seeds float", ta: "நல்ல விதைகள் மிதக்கும்"),
        LocalizedString(en: "Good seeds sink", ta: "நல்ல விதைகள் மூழ்கும்"),
        LocalizedString(en: "All seeds float", ta: "அனைத்து விதைகளும் மிதக்கும்"),
        LocalizedString(en: "Seeds germinate", ta: "விதைகள் முளைக்கும்"),
      ],
      correctQuizIndex: 1,
    ),
    LessonStep(
      title: "Final Quiz: Q4",
      propexSays: LocalizedString(
          en: "What temperature is ideal for rice growth?",
          ta: "நெல் வளர்ச்சிக்கு உகந்த வெப்பநிலை எது?"
      ),
      type: StepType.mcqQuiz,
      quizOptions: [
        LocalizedString(en: "0–10°C", ta: "0–10°C"),
        LocalizedString(en: "10–15°C", ta: "10–15°C"),
        LocalizedString(en: "20–35°C", ta: "20–35°C"),
        LocalizedString(en: "40–50°C", ta: "40–50°C"),
      ],
      correctQuizIndex: 2,
    ),
    LessonStep(
      title: "Final Quiz: Q5",
      propexSays: LocalizedString(
          en: "Which soil is best for rice?",
          ta: "நெல்லுக்கு எந்த மண் மிகவும் சிறந்தது?"
      ),
      type: StepType.mcqQuiz,
      quizOptions: [
        LocalizedString(en: "Sandy soil", ta: "மணல் மண்"),
        LocalizedString(en: "Rocky soil", ta: "பாறை மண்"),
        LocalizedString(en: "Clay loam soil", ta: "களிமண் கலந்த வண்டல் மண்"),
        LocalizedString(en: "Gravel", ta: "சரளை மண்"),
      ],
      correctQuizIndex: 2,
    ),
  ];
}

// --- MAIN ENGINE APP SCREEN ---
class RiceLessonEngineScreen extends StatefulWidget {
  final String? initialLanguageCode;
  const RiceLessonEngineScreen({super.key, this.initialLanguageCode});

  @override
  State<RiceLessonEngineScreen> createState() => _RiceLessonEngineScreenState();
}

class _RiceLessonEngineScreenState extends State<RiceLessonEngineScreen> {
  int _currentStepIdx = 0;
  int _learnerScore = 0;
  final int _maxPossibleScore = 100;

  int _completedTasks = 0;
  final int _totalInteractiveTasks = 8;
  bool _isEnglish = true;
  bool _isDarkMode = true; // Mode tracking option

  List<String> _shuffledSequenceList = [];
  MascotMood _currentMood = MascotMood.happy;

  final List<LocalizedString> _correctFeedback = [
    const LocalizedString(en: "Incredible work! 🎉", ta: "அற்புதமான செயல்! 🎉"),
    const LocalizedString(en: "Spot on accuracy! 🌟", ta: "சரியான தேர்வு! 🌟"),
    const LocalizedString(en: "Magnificent selection! ✨", ta: "மிகச்சிறந்த தேர்வு! ✨"),
  ];

  final List<LocalizedString> _wrongFeedback = [
    const LocalizedString(en: "Don't worry, let's keep growing! 🌱", ta: "கவலைப்படாதீர்கள், தொடர்ந்து கற்றுக் கொள்வோம்! 🌱"),
    const LocalizedString(en: "Every mistake makes us sharper! 🧠", ta: "ஒவ்வொரு தவறும் நம்மை மேம்படுத்தும்! 🧠"),
    const LocalizedString(en: "Almost there! Let's try the next milestone.", ta: "நெருங்கிவிட்டீர்கள்! அடுத்த கட்டத்தை முயற்சிப்போம்."),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialLanguageCode != null) {
      final code = widget.initialLanguageCode!.toLowerCase();
      if (code.contains("ta") || code.contains("tamil")) {
        _isEnglish = false;
      }
    }
    _reinitializeSequenceGame();
  }

  void _reinitializeSequenceGame() {
    final originalItems = RiceContentRepository.steps[_currentStepIdx].contentItems;
    if (originalItems != null) {
      _shuffledSequenceList = List.from(originalItems.map((e) => _isEnglish ? e.en : e.ta))..shuffle();
    }
  }

  void _calculatePerformanceScore() {
    setState(() {
      // Dynamic score update logic applied perfectly here
      _learnerScore = ((_completedTasks / _totalInteractiveTasks) * _maxPossibleScore).round().clamp(0, _maxPossibleScore);
    });
  }

  void _advanceNextScreen() {
    if (_currentStepIdx < RiceContentRepository.steps.length - 1) {
      setState(() {
        _currentStepIdx++;
        _currentMood = (_currentStepIdx % 3 == 0) ? MascotMood.proud : MascotMood.happy;
        if (RiceContentRepository.steps[_currentStepIdx].type == StepType.gameSequence) {
          _reinitializeSequenceGame();
        }
      });
    } else {
      _renderVictorySheet();
    }
  }

  void _processEvaluationResult(bool isCorrect) {
    if (isCorrect) {
      _completedTasks++;
      _calculatePerformanceScore();
    }

    setState(() {
      _currentMood = isCorrect ? MascotMood.proud : MascotMood.curious;
    });

    final randomIdx = Random().nextInt(3);
    final feedbackString = isCorrect
        ? (_isEnglish ? _correctFeedback[randomIdx].en : _correctFeedback[randomIdx].ta)
        : (_isEnglish ? _wrongFeedback[randomIdx].en : _wrongFeedback[randomIdx].ta);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(isCorrect ? Icons.check_circle_rounded : Icons.error_outline_rounded, color: Colors.white, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                feedbackString,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444),
        duration: const Duration(milliseconds: 1800),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 32, left: 24, right: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
    Future.delayed(const Duration(milliseconds: 1900), _advanceNextScreen);
  }

  void _triggerQuitVerificationDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: _isDarkMode ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 5, decoration: BoxDecoration(color: _isDarkMode ? const Color(0xFF475569) : const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 24),
            Text(
              _isEnglish ? "Quit Lesson Map?" : "பாடத்திலிருந்து வெளியேற வேண்டுமா?",
              style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xFF0F172A), fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            Text(
              _isEnglish ? "Your accumulated learning points and state progress will be lost." : "நீங்கள் இதுவரை சேர்த்த கற்றல் புள்ளிகள் மற்றும் முன்னேற்றம் சேமிக்கப்படாது.",
              textAlign: TextAlign.center,
              style: TextStyle(color: _isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B), fontSize: 14, height: 1.4, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: _isDarkMode ? const Color(0xFF475569) : const Color(0xFFCBD5E1), width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: Text(_isEnglish ? "CANCEL" : "ரத்துசெய்", style: TextStyle(color: _isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B), fontWeight: FontWeight.w900)),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        Navigator.pop(context);
                      },
                      child: Text(_isEnglish ? "QUIT" : "வெளியேறு", style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _renderVictorySheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: _isDarkMode ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("👨‍🌾", style: TextStyle(fontSize: 64)),
            const SizedBox(height: 16),
            Text(
              _isEnglish ? "COURSE COMPLETED!" : "பாடம் நிறைவடைந்தது!",
              style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: 1.2),
            ),
            const SizedBox(height: 10),
            Text(
              _isEnglish ? "Fantastic job! You completed all lessons and verified your skills flawlessly." : "அருமையான வேலை! நீங்கள் அனைத்து பாடங்களையும் முடித்து உங்கள் திறமைகளை நிரூபித்துள்ளீர்கள்.",
              textAlign: TextAlign.center,
              style: TextStyle(color: _isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B), fontWeight: FontWeight.w600, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: _isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF10B981).withOpacity(0.4), width: 1.5),
              ),
              child: Text(
                _isEnglish ? "Final Score: $_learnerScore / $_maxPossibleScore XP" : "இறுதிப்புள்ளி: $_learnerScore / $_maxPossibleScore XP",
                textAlign: TextAlign.center,
                style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xFF0F172A), fontWeight: FontWeight.w900, fontSize: 22),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _currentStepIdx = 0;
                    _learnerScore = 0;
                    _completedTasks = 0;
                    _currentMood = MascotMood.happy;
                  });
                },
                child: Text(_isEnglish ? "Restart Lesson Map" : "மீண்டும் தொடங்குக", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = RiceContentRepository.steps[_currentStepIdx];
    final backgroundColor = _isDarkMode ? const Color(0xFF0F172A) : Colors.white;
    final cardColor = _isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC);
    final borderColor = _isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);
    final titleTextColor = _isDarkMode ? Colors.white : const Color(0xFF0F172A);
    final bodyTextColor = _isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF334155);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close_rounded, color: _isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B), size: 26),
          onPressed: _triggerQuitVerificationDialog,
        ),
        title: Text(
          _isEnglish ? "Seed Propagation in Rice" : "நெல்லில் விதை இனப்பெருக்கம்",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: titleTextColor),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: const Color(0xFF34D399)),
            onPressed: () => setState(() => _isDarkMode = !_isDarkMode),
          ),
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _isEnglish = !_isEnglish;
                    if (currentStep.type == StepType.gameSequence) {
                      _reinitializeSequenceGame();
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: Text(
                    _isEnglish ? "தமிழ்" : "EN",
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: Color(0xFF34D399)),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 10,
                      color: cardColor,
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: (_currentStepIdx + 1) / RiceContentRepository.steps.length,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(colors: [Color(0xFF34D399), Color(0xFF10B981)]),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1),
                  ),
                  child: Row(
                    children: [
                      const Text("🏆 ", style: TextStyle(fontSize: 13)),
                      Text(
                        "$_learnerScore/$_maxPossibleScore XP",
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: titleTextColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: SingleChildScrollView(
                key: ValueKey<int>(_currentStepIdx),
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: borderColor, width: 1.5),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(_isDarkMode ? 0.2 : 0.05), blurRadius: 15, offset: const Offset(0, 6))],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HumanMascotAvatar(mood: _currentMood, isDarkMode: _isDarkMode),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _isEnglish ? "PROPEX EXPERT" : "புரோபெக்ஸ் நிபுணர்",
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Color(0xFF34D399), letterSpacing: 1.5),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _isEnglish ? currentStep.propexSays.en : currentStep.propexSays.ta,
                                  style: TextStyle(fontSize: 15, height: 1.5, fontWeight: FontWeight.w700, color: titleTextColor),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    if (currentStep.localImageName != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Container(
                          height: 190,
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            color: cardColor,
                            border: Border.all(color: borderColor, width: 1.5),
                          ),
                          child: Image.asset(
                            "assets/images/${currentStep.localImageName}",
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.broken_image_rounded, size: 42, color: Color(0xFF64748B)),
                                    const SizedBox(height: 8),
                                    Text(
                                      "Insert: assets/images/${currentStep.localImageName}",
                                      style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w800, fontSize: 13),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],

                    if (currentStep.type == StepType.textLesson) ...[
                      if (currentStep.contentItems != null)
                        ...List.generate(currentStep.contentItems!.length, (index) {
                          final data = currentStep.contentItems![index];
                          return TactileStaggerAnimation(
                            index: index,
                            child: HighGradeVisualCard(contentBody: _isEnglish ? data.en : data.ta, isPositive: true, isDarkMode: _isDarkMode),
                          );
                        }),
                      if (currentStep.badContentItems != null)
                        ...List.generate(currentStep.badContentItems!.length, (index) {
                          final data = currentStep.badContentItems![index];
                          return TactileStaggerAnimation(
                            index: index + 3,
                            child: HighGradeVisualCard(contentBody: _isEnglish ? data.en : data.ta, isPositive: false, isDarkMode: _isDarkMode),
                          );
                        }),
                    ]

                    else if (currentStep.type == StepType.gameTapTarget) ...[
                      Row(
                        children: List.generate(currentStep.contentItems!.length, (idx) {
                          final rawData = currentStep.contentItems![idx];
                          final bool isHealthySeed = rawData.en.contains("Healthy seed");
                          return Expanded(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              child: SpringBounceButton(
                                onPressed: () => _processEvaluationResult(isHealthySeed),
                                child: Container(
                                  height: 140,
                                  decoration: BoxDecoration(
                                    color: cardColor,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: isHealthySeed ? const Color(0xFF10B981) : borderColor, width: 2),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(isHealthySeed ? Icons.spa_rounded : Icons.heart_broken_rounded, size: 36, color: isHealthySeed ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                      const SizedBox(height: 12),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Text(
                                          _isEnglish ? rawData.en : rawData.ta,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: titleTextColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      )
                    ]

                    else if (currentStep.type == StepType.gameSequence) ...[
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(24), border: Border.all(color: borderColor)),
                          child: Column(
                            children: [
                              Text(
                                _isEnglish ? "Hold and drag lines to order workflow:" : "வரிசையை ஒழுங்குபடுத்த வரிகளை அழுத்தி இழுக்கவும்:",
                                style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF94A3B8), fontSize: 13),
                              ),
                              const SizedBox(height: 16),
                              ReorderableListView(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                onReorder: (oldIndex, newIndex) {
                                  setState(() {
                                    if (newIndex > oldIndex) newIndex -= 1;
                                    final item = _shuffledSequenceList.removeAt(oldIndex);
                                    _shuffledSequenceList.insert(newIndex, item);
                                  });
                                },
                                children: List.generate(_shuffledSequenceList.length, (index) {
                                  return Container(
                                    key: ValueKey(_shuffledSequenceList[index]),
                                    margin: const EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(color: backgroundColor, borderRadius: BorderRadius.circular(14), border: Border.all(color: borderColor)),
                                    child: ListTile(
                                      dense: true,
                                      leading: CircleAvatar(backgroundColor: const Color(0xFF10B981), radius: 11, child: Text("${index + 1}", style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                                      title: Text(_shuffledSequenceList[index], style: TextStyle(fontWeight: FontWeight.w800, color: titleTextColor, fontSize: 14)),
                                      trailing: const Icon(Icons.drag_indicator_rounded, color: Color(0xFF64748B)),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
                                  onPressed: () {
                                    bool isSuccess = true;
                                    for (int i = 0; i < currentStep.contentItems!.length; i++) {
                                      final currentStringVal = _isEnglish ? currentStep.contentItems![i].en : currentStep.contentItems![i].ta;
                                      if (_shuffledSequenceList[i] != currentStringVal) isSuccess = false;
                                    }
                                    _processEvaluationResult(isSuccess);
                                  },
                                  child: Text(_isEnglish ? "Verify Sequence Chain" : "வரிசையை சரிபார்", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                                ),
                              )
                            ],
                          ),
                        )
                      ]

                      else if (currentStep.type == StepType.gameBinaryCheck) ...[
                          Column(
                            children: List.generate(currentStep.contentItems!.length, (index) {
                              final itemData = currentStep.contentItems![index];
                              final bool isHealthySeedlingItem = itemData.en.contains("Healthy seedling");
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: SpringBounceButton(
                                  onPressed: () => _processEvaluationResult(isHealthySeedlingItem),
                                  child: Container(
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(18), border: Border.all(color: borderColor)),
                                    child: Row(
                                      children: [
                                        Icon(isHealthySeedlingItem ? Icons.check_circle_rounded : Icons.cancel_rounded, color: isHealthySeedlingItem ? const Color(0xFF10B981) : const Color(0xFFEF4444), size: 24),
                                        const SizedBox(width: 16),
                                        Text(_isEnglish ? itemData.en : itemData.ta, style: TextStyle(fontWeight: FontWeight.w900, color: titleTextColor, fontSize: 14)),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          )
                        ]

                        else if (currentStep.type == StepType.mcqQuiz) ...[
                            ...List.generate(currentStep.quizOptions!.length, (idx) {
                              final optionData = currentStep.quizOptions![idx];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: SpringBounceButton(
                                  onPressed: () => _processEvaluationResult(idx == currentStep.correctQuizIndex),
                                  child: Container(
                                    padding: const EdgeInsets.all(18),
                                    decoration: BoxDecoration(
                                      color: cardColor,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(color: borderColor, width: 1.5),
                                    ),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 14,
                                          backgroundColor: backgroundColor,
                                          child: Text(String.fromCharCode(65 + idx), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF34D399))),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(child: Text(_isEnglish ? optionData.en : optionData.ta, style: TextStyle(fontWeight: FontWeight.w800, color: bodyTextColor, fontSize: 14.5))),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                  ],
                ),
              ),
            ),
          ),

          if (currentStep.type == StepType.textLesson)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardColor,
                border: Border(top: BorderSide(color: borderColor, width: 1.5)),
              ),
              child: Row(
                children: [
                  if (_currentStepIdx > 0)
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        side: BorderSide(color: _isDarkMode ? const Color(0xFF64748B) : const Color(0xFFCBD5E1), width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        setState(() {
                          _currentStepIdx--;
                          if (RiceContentRepository.steps[_currentStepIdx].type == StepType.gameSequence) {
                            _reinitializeSequenceGame();
                          }
                        });
                      },
                      child: const Text("BACK", style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF94A3B8))),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _advanceNextScreen,
                      child: Text(_isEnglish ? "CONTINUE" : "தொடர்க", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// --- MASCOT CHARACTER MODEL LAYER ---
class HumanMascotAvatar extends StatelessWidget {
  final MascotMood mood;
  final bool isDarkMode;
  const HumanMascotAvatar({super.key, required this.mood, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    String facialExpression = "😊";
    Color baseBorderColor = const Color(0xFF10B981);

    if (mood == MascotMood.proud) {
      facialExpression = "😎";
      baseBorderColor = const Color(0xFFF59E0B);
    } else if (mood == MascotMood.curious) {
      facialExpression = "🧐";
      baseBorderColor = const Color(0xFF3B82F6);
    }

    return Container(
      width: 56,
      height: 64,
      decoration: BoxDecoration(
        color: baseBorderColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: baseBorderColor, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(facialExpression, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 2),
          Text("EXPERT", style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: isDarkMode ? Colors.white70 : const Color(0xFF334155))),
        ],
      ),
    );
  }
}

// --- DATA LIST SUB-CARD TILES ---
class HighGradeVisualCard extends StatelessWidget {
  final String contentBody;
  final bool isPositive;
  final bool isDarkMode;
  const HighGradeVisualCard({super.key, required this.contentBody, required this.isPositive, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: isPositive ? const Color(0xFF10B981).withOpacity(0.3) : const Color(0xFFEF4444).withOpacity(0.3),
            width: 1.5
        ),
      ),
      child: Row(
        children: [
          Icon(
            isPositive ? Icons.check_circle_outline_rounded : Icons.remove_circle_outline_rounded,
            color: isPositive ? const Color(0xFF34D399) : const Color(0xFFF87171),
            size: 22,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              contentBody,
              style: TextStyle(fontWeight: FontWeight.w700, color: isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A), fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// --- MOTION TRANSLATION INTERFACES ---
class TactileStaggerAnimation extends StatefulWidget {
  final Widget child;
  final int index;
  const TactileStaggerAnimation({super.key, required this.child, required this.index});

  @override
  State<TactileStaggerAnimation> createState() => _TactileStaggerAnimationState();
}

class _TactileStaggerAnimationState extends State<TactileStaggerAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0.0, 0.15), end: Offset.zero).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.index * 30), () {
      if (mounted) _animCtrl.forward();
    });
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _fade, child: SlideTransition(position: _slide, child: widget.child));
  }
}

// --- SPRING BOUNCE ACTION CONTROLLER ---
class SpringBounceButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  const SpringBounceButton({super.key, required this.child, required this.onPressed});

  @override
  State<SpringBounceButton> createState() => _SpringBounceButtonState();
}

class _SpringBounceButtonState extends State<SpringBounceButton> with SingleTickerProviderStateMixin {
  double _btnScale = 1.0;
  late AnimationController _bounceCtrl;

  @override
  void initState() {
    super.initState();
    _bounceCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 50), lowerBound: 0.0, upperBound: 0.03)
      ..addListener(() {
        setState(() => _btnScale = 1.0 - _bounceCtrl.value);
      });
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _bounceCtrl.forward(),
      onTapUp: (_) {
        _bounceCtrl.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _bounceCtrl.reverse(),
      child: Transform.scale(scale: _btnScale, child: widget.child),
    );
  }
}