import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'services/voice_service.dart';
import 'modules/darktheme.dart';
import 'modules/emergency_support_module.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  runApp(const SehatBuddy());
}

// ============================================================
// GLOBAL APP SETTINGS
// ============================================================

class AppSettings {
  static String language = 'English';
  static ThemeMode themeMode = ThemeMode.light;

  static final ValueNotifier<int> settingsNotifier =
      ValueNotifier<int>(0);

  static void changeLanguage(String value) {
    language = value;
    settingsNotifier.value++;
  }

  static void toggleTheme() {
    themeMode = themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    settingsNotifier.value++;
  }
}

// ============================================================
// TRANSLATIONS
// ============================================================

class AppText {
  static const Map<String, Map<String, String>> translations = {
    'English': {
      'chooseLanguage': 'Choose Your Language',
      'english': 'English',
      'hindi': 'Hindi',
      'bengali': 'Bengali',
      'odia': 'Odia',
      'continue': 'Continue',

      'loginAs': 'Login As',
      'healthcareProfessional': 'Healthcare Professional',
      'patient': 'Patient',

      'patientLogin': 'Patient Login',
      'yourName': 'Your Name',
      'yourAge': 'Your Age',
      'enterName': 'Enter your name',
      'enterAge': 'Enter your age',

      'registrationNumber': 'Registration Number',
      'enterRegistrationNumber':
          'Enter your medical registration number',
      'professionalLogin': 'Healthcare Professional Login',
      'professionalDashboard':
          'Healthcare Professional Dashboard',

      'invalidName': 'Please enter your name.',
      'invalidAge': 'Please enter a valid age.',
      'invalidRegistration':
          'Please enter your registration number.',

      'adultHealth': 'Adult Health',
      'kidsHealth': 'Kids Health',
      'elderHealth': 'Elder Health',

      'hello': 'Hello',
      'healthCompanion':
          'Your Friendly Healthcare Companion',

      'healthOverview': 'Health Overview',
      'sleep': 'Sleep',
      'water': 'Water Intake',
      'bloodPressure': 'Blood Pressure',
      'heartRate': 'Heart Rate',
      'bloodSugar': 'Blood Sugar',
      'weight': 'Weight',

      'doctorReport': 'Doctor\'s Report',
      'lastVisit': 'Last Visit',
      'doctor': 'Doctor',
      'diagnosis': 'Diagnosis',
      'prescription': 'Prescription',

      'medicine': 'Today\'s Medicine',
      'addMedicine': 'Add Medicine',
      'history': 'Medicine History',
      'appointment': 'Doctor Visit',
      'healthTips': 'Health Tips',

      'emergency': 'Emergency',
      'ambulance': 'Call Ambulance (108)',

      'profile': 'Your Profile',
      'helpdesk': 'Helpdesk',
      'logout': 'Logout',

      'theme': 'Theme',
      'light': 'Light',
      'dark': 'Dark',

      'changeMedicine': 'Change Medicine',
      'listen': 'Listen to Reminder',
      'taken': 'I Took My Medicine',
      'medicineTaken': 'Medicine Taken ✓',
      'noMedicine': 'No medicine added',
      'saveMedicine': 'Save Medicine',
      'medicineName': 'Medicine Name',
      'medicineTime': 'Medicine Time',

      'dailyTips': 'Daily Health Tips',
      'close': 'Close',

      'contactHelpdesk': 'Contact Helpdesk',
      'helpMessage':
          'If you are facing any problem with the app, please contact our helpdesk.',
      'callHelpdesk': 'Contact Support',

      'professionalMessage':
          'Healthcare Professional login will be available soon.',

      'currentQueries': 'Current Queries',
      'noQueries': 'No patient queries at the moment.',
      'linkedPatients': 'Linked Patients',
      'noPatients': 'No patients linked yet.',
      'patientDetails': 'Patient Details',
      'addPatient': 'Add New Patient',
      'editPatient': 'Edit Patient',
      'patientName': 'Patient Name',
      'savePatient': 'Save Patient',
      'cancel': 'Cancel',
      'query': 'Query',
      'reply': 'Reply',
      'sendReply': 'Send Reply',
      'back': 'Back',
    },

    'Hindi': {
      'chooseLanguage': 'अपनी भाषा चुनें',
      'english': 'अंग्रेज़ी',
      'hindi': 'हिन्दी',
      'bengali': 'बंगाली',
      'odia': 'ओड़िया',
      'continue': 'जारी रखें',

      'loginAs': 'लॉगिन करें',
      'healthcareProfessional': 'स्वास्थ्य पेशेवर',
      'patient': 'मरीज़',

      'patientLogin': 'मरीज़ लॉगिन',
      'yourName': 'आपका नाम',
      'yourAge': 'आपकी उम्र',
      'enterName': 'अपना नाम दर्ज करें',
      'enterAge': 'अपनी उम्र दर्ज करें',

      'registrationNumber': 'रजिस्ट्रेशन नंबर',
      'enterRegistrationNumber':
          'अपना मेडिकल रजिस्ट्रेशन नंबर दर्ज करें',
      'professionalLogin': 'स्वास्थ्य पेशेवर लॉगिन',
      'professionalDashboard':
          'स्वास्थ्य पेशेवर डैशबोर्ड',

      'invalidName': 'कृपया अपना नाम दर्ज करें।',
      'invalidAge': 'कृपया सही उम्र दर्ज करें।',
      'invalidRegistration':
          'कृपया अपना रजिस्ट्रेशन नंबर दर्ज करें।',

      'adultHealth': 'वयस्क स्वास्थ्य',
      'kidsHealth': 'बच्चों का स्वास्थ्य',
      'elderHealth': 'बुजुर्ग स्वास्थ्य',

      'hello': 'नमस्ते',
      'healthCompanion': 'आपका स्वास्थ्य साथी',

      'healthOverview': 'स्वास्थ्य अवलोकन',
      'sleep': 'नींद',
      'water': 'पानी का सेवन',
      'bloodPressure': 'ब्लड प्रेशर',
      'heartRate': 'हृदय गति',
      'bloodSugar': 'ब्लड शुगर',
      'weight': 'वजन',

      'doctorReport': 'डॉक्टर की रिपोर्ट',
      'lastVisit': 'अंतिम मुलाकात',
      'doctor': 'डॉक्टर',
      'diagnosis': 'निदान',
      'prescription': 'दवा',

      'medicine': 'आज की दवा',
      'addMedicine': 'दवा जोड़ें',
      'history': 'दवा इतिहास',
      'appointment': 'डॉक्टर की मुलाकात',
      'healthTips': 'स्वास्थ्य सुझाव',

      'emergency': 'आपातकाल',
      'ambulance': 'एम्बुलेंस बुलाएँ (108)',

      'profile': 'आपकी प्रोफ़ाइल',
      'helpdesk': 'हेल्पडेस्क',
      'logout': 'लॉगआउट',

      'theme': 'थीम',
      'light': 'लाइट',
      'dark': 'डार्क',

      'changeMedicine': 'दवा बदलें',
      'listen': 'रिमाइंडर सुनें',
      'taken': 'मैंने दवा ले ली',
      'medicineTaken': 'दवा ले ली ✓',
      'noMedicine': 'कोई दवा नहीं जोड़ी गई',
      'saveMedicine': 'दवा सेव करें',
      'medicineName': 'दवा का नाम',
      'medicineTime': 'दवा का समय',

      'dailyTips': 'दैनिक स्वास्थ्य सुझाव',
      'close': 'बंद करें',

      'contactHelpdesk': 'हेल्पडेस्क से संपर्क करें',
      'helpMessage':
          'यदि आपको ऐप में कोई समस्या आ रही है, तो हमारे हेल्पडेस्क से संपर्क करें।',
      'callHelpdesk': 'सपोर्ट से संपर्क करें',

      'professionalMessage':
          'हेल्थकेयर प्रोफेशनल लॉगिन जल्द उपलब्ध होगा।',

      'currentQueries': 'वर्तमान प्रश्न',
      'noQueries': 'अभी कोई मरीज का प्रश्न नहीं है।',
      'linkedPatients': 'लिंक किए गए मरीज',
      'noPatients': 'अभी कोई मरीज लिंक नहीं है।',
      'patientDetails': 'मरीज की जानकारी',
      'addPatient': 'नया मरीज जोड़ें',
      'editPatient': 'मरीज को एडिट करें',
      'patientName': 'मरीज का नाम',
      'savePatient': 'मरीज सेव करें',
      'cancel': 'रद्द करें',
      'query': 'प्रश्न',
      'reply': 'उत्तर',
      'sendReply': 'उत्तर भेजें',
      'back': 'वापस',
    },

    'Bengali': {
      'chooseLanguage': 'আপনার ভাষা নির্বাচন করুন',
      'english': 'ইংরেজি',
      'hindi': 'হিন্দি',
      'bengali': 'বাংলা',
      'odia': 'ওড়িয়া',
      'continue': 'চালিয়ে যান',

      'loginAs': 'লগইন করুন',
      'healthcareProfessional': 'স্বাস্থ্যসেবা পেশাদার',
      'patient': 'রোগী',

      'patientLogin': 'রোগীর লগইন',
      'yourName': 'আপনার নাম',
      'yourAge': 'আপনার বয়স',
      'enterName': 'আপনার নাম লিখুন',
      'enterAge': 'আপনার বয়স লিখুন',

      'registrationNumber': 'রেজিস্ট্রেশন নম্বর',
      'enterRegistrationNumber':
          'আপনার মেডিকেল রেজিস্ট্রেশন নম্বর লিখুন',
      'professionalLogin': 'স্বাস্থ্যসেবা পেশাদার লগইন',
      'professionalDashboard':
          'স্বাস্থ্যসেবা পেশাদার ড্যাশবোর্ড',

      'invalidName': 'অনুগ্রহ করে আপনার নাম লিখুন।',
      'invalidAge': 'অনুগ্রহ করে সঠিক বয়স লিখুন।',
      'invalidRegistration':
          'অনুগ্রহ করে রেজিস্ট্রেশন নম্বর লিখুন।',

      'adultHealth': 'প্রাপ্তবয়স্ক স্বাস্থ্য',
      'kidsHealth': 'শিশুদের স্বাস্থ্য',
      'elderHealth': 'বয়স্কদের স্বাস্থ্য',

      'hello': 'নমস্কার',
      'healthCompanion': 'আপনার স্বাস্থ্য সহায়ক',

      'healthOverview': 'স্বাস্থ্য পর্যালোচনা',
      'sleep': 'ঘুম',
      'water': 'জল গ্রহণ',
      'bloodPressure': 'রক্তচাপ',
      'heartRate': 'হৃদস্পন্দন',
      'bloodSugar': 'রক্তে শর্করা',
      'weight': 'ওজন',

      'doctorReport': 'ডাক্তারের রিপোর্ট',
      'lastVisit': 'শেষ দেখা',
      'doctor': 'ডাক্তার',
      'diagnosis': 'রোগ নির্ণয়',
      'prescription': 'প্রেসক্রিপশন',

      'medicine': 'আজকের ওষুধ',
      'addMedicine': 'ওষুধ যোগ করুন',
      'history': 'ওষুধের ইতিহাস',
      'appointment': 'ডাক্তারের সাক্ষাৎ',
      'healthTips': 'স্বাস্থ্য পরামর্শ',

      'emergency': 'জরুরি অবস্থা',
      'ambulance': 'অ্যাম্বুলেন্স ডাকুন (108)',

      'profile': 'আপনার প্রোফাইল',
      'helpdesk': 'হেল্পডেস্ক',
      'logout': 'লগআউট',

      'theme': 'থিম',
      'light': 'লাইট',
      'dark': 'ডার্ক',

      'changeMedicine': 'ওষুধ পরিবর্তন করুন',
      'listen': 'রিমাইন্ডার শুনুন',
      'taken': 'আমি ওষুধ নিয়েছি',
      'medicineTaken': 'ওষুধ নেওয়া হয়েছে ✓',
      'noMedicine': 'কোনো ওষুধ যোগ করা হয়নি',
      'saveMedicine': 'ওষুধ সংরক্ষণ করুন',
      'medicineName': 'ওষুধের নাম',
      'medicineTime': 'ওষুধের সময়',

      'dailyTips': 'দৈনিক স্বাস্থ্য পরামর্শ',
      'close': 'বন্ধ করুন',

      'contactHelpdesk': 'হেল্পডেস্কে যোগাযোগ করুন',
      'helpMessage':
          'অ্যাপ নিয়ে কোনো সমস্যা হলে আমাদের হেল্পডেস্কে যোগাযোগ করুন।',
      'callHelpdesk': 'সাপোর্টে যোগাযোগ করুন',

      'professionalMessage':
          'হেলথকেয়ার প্রফেশনাল লগইন শীঘ্রই উপলব্ধ হবে।',

      'currentQueries': 'বর্তমান প্রশ্ন',
      'noQueries': 'এই মুহূর্তে কোনো রোগীর প্রশ্ন নেই।',
      'linkedPatients': 'লিঙ্ক করা রোগী',
      'noPatients': 'এখনও কোনো রোগী লিঙ্ক করা হয়নি।',
      'patientDetails': 'রোগীর তথ্য',
      'addPatient': 'নতুন রোগী যোগ করুন',
      'editPatient': 'রোগী সম্পাদনা করুন',
      'patientName': 'রোগীর নাম',
      'savePatient': 'রোগী সংরক্ষণ করুন',
      'cancel': 'বাতিল',
      'query': 'প্রশ্ন',
      'reply': 'উত্তর',
      'sendReply': 'উত্তর পাঠান',
      'back': 'ফিরে যান',
    },

    'Odia': {
      'chooseLanguage': 'ଆପଣଙ୍କ ଭାଷା ବାଛନ୍ତୁ',
      'english': 'ଇଂରାଜୀ',
      'hindi': 'ହିନ୍ଦୀ',
      'bengali': 'ବଙ୍ଗଳା',
      'odia': 'ଓଡ଼ିଆ',
      'continue': 'ଆଗକୁ ଯାଆନ୍ତୁ',

      'loginAs': 'ଲଗଇନ୍ କରନ୍ତୁ',
      'healthcareProfessional': 'ସ୍ୱାସ୍ଥ୍ୟସେବା ପେଶାଦାର',
      'patient': 'ରୋଗୀ',

      'patientLogin': 'ରୋଗୀ ଲଗଇନ୍',
      'yourName': 'ଆପଣଙ୍କ ନାମ',
      'yourAge': 'ଆପଣଙ୍କ ବୟସ',
      'enterName': 'ଆପଣଙ୍କ ନାମ ଲେଖନ୍ତୁ',
      'enterAge': 'ଆପଣଙ୍କ ବୟସ ଲେଖନ୍ତୁ',

      'registrationNumber': 'ପଞ୍ଜୀକରଣ ନମ୍ବର',
      'enterRegistrationNumber':
          'ଆପଣଙ୍କ ମେଡିକାଲ୍ ପଞ୍ଜୀକରଣ ନମ୍ବର ଲେଖନ୍ତୁ',
      'professionalLogin': 'ସ୍ୱାସ୍ଥ୍ୟସେବା ପେଶାଦାର ଲଗଇନ୍',
      'professionalDashboard':
          'ସ୍ୱାସ୍ଥ୍ୟସେବା ପେଶାଦାର ଡ୍ୟାସବୋର୍ଡ',

      'invalidName': 'ଦୟାକରି ଆପଣଙ୍କ ନାମ ଲେଖନ୍ତୁ।',
      'invalidAge': 'ଦୟାକରି ସଠିକ୍ ବୟସ ଲେଖନ୍ତୁ।',
      'invalidRegistration':
          'ଦୟାକରି ପଞ୍ଜୀକରଣ ନମ୍ବର ଲେଖନ୍ତୁ।',

      'adultHealth': 'ବୟସ୍କ ସ୍ୱାସ୍ଥ୍ୟ',
      'kidsHealth': 'ଶିଶୁ ସ୍ୱାସ୍ଥ୍ୟ',
      'elderHealth': 'ବୟସ୍କ ସ୍ୱାସ୍ଥ୍ୟ',

      'hello': 'ନମସ୍କାର',
      'healthCompanion': 'ଆପଣଙ୍କ ସ୍ୱାସ୍ଥ୍ୟ ସାଥୀ',

      'healthOverview': 'ସ୍ୱାସ୍ଥ୍ୟ ସମୀକ୍ଷା',
      'sleep': 'ନିଦ',
      'water': 'ପାଣି ସେବନ',
      'bloodPressure': 'ରକ୍ତଚାପ',
      'heartRate': 'ହୃଦସ୍ପନ୍ଦନ',
      'bloodSugar': 'ରକ୍ତ ଶର୍କରା',
      'weight': 'ଓଜନ',

      'doctorReport': 'ଡାକ୍ତରଙ୍କ ରିପୋର୍ଟ',
      'lastVisit': 'ଶେଷ ସାକ୍ଷାତ',
      'doctor': 'ଡାକ୍ତର',
      'diagnosis': 'ରୋଗ ନିର୍ଣ୍ଣୟ',
      'prescription': 'ପ୍ରେସକ୍ରିପସନ୍',

      'medicine': 'ଆଜିର ଔଷଧ',
      'addMedicine': 'ଔଷଧ ଯୋଗ କରନ୍ତୁ',
      'history': 'ଔଷଧ ଇତିହାସ',
      'appointment': 'ଡାକ୍ତର ସାକ୍ଷାତ',
      'healthTips': 'ସ୍ୱାସ୍ଥ୍ୟ ପରାମର୍ଶ',

      'emergency': 'ଜରୁରୀକାଳୀନ',
      'ambulance': 'ଆମ୍ବୁଲାନ୍ସ ଡାକନ୍ତୁ (108)',

      'profile': 'ଆପଣଙ୍କ ପ୍ରୋଫାଇଲ୍',
      'helpdesk': 'ହେଲ୍ପଡେସ୍କ',
      'logout': 'ଲଗଆଉଟ୍',

      'theme': 'ଥିମ୍',
      'light': 'ଲାଇଟ୍',
      'dark': 'ଡାର୍କ',

      'changeMedicine': 'ଔଷଧ ପରିବର୍ତ୍ତନ କରନ୍ତୁ',
      'listen': 'ରିମାଇଣ୍ଡର ଶୁଣନ୍ତୁ',
      'taken': 'ମୁଁ ଔଷଧ ନେଇଛି',
      'medicineTaken': 'ଔଷଧ ନିଆଯାଇଛି ✓',
      'noMedicine': 'କୌଣସି ଔଷଧ ଯୋଗ କରାଯାଇନାହିଁ',
      'saveMedicine': 'ଔଷଧ ସେଭ୍ କରନ୍ତୁ',
      'medicineName': 'ଔଷଧ ନାମ',
      'medicineTime': 'ଔଷଧ ସମୟ',

      'dailyTips': 'ଦୈନିକ ସ୍ୱାସ୍ଥ୍ୟ ପରାମର୍ଶ',
      'close': 'ବନ୍ଦ କରନ୍ତୁ',

      'contactHelpdesk': 'ହେଲ୍ପଡେସ୍କ ସହିତ ଯୋଗାଯୋଗ',
      'helpMessage':
          'ଆପ୍‌ରେ କୌଣସି ସମସ୍ୟା ହେଲେ ଆମ ହେଲ୍ପଡେସ୍କ ସହିତ ଯୋଗାଯୋଗ କରନ୍ତୁ।',
      'callHelpdesk': 'ସପୋର୍ଟ ସହିତ ଯୋଗାଯୋଗ',

      'professionalMessage':
          'ହେଲ୍ଥକେୟାର ପ୍ରୋଫେସନାଲ୍ ଲଗଇନ୍ ଶୀଘ୍ର ଉପଲବ୍ଧ ହେବ।',

      'currentQueries': 'ବର୍ତ୍ତମାନ ପ୍ରଶ୍ନ',
      'noQueries': 'ବର୍ତ୍ତମାନ କୌଣସି ରୋଗୀ ପ୍ରଶ୍ନ ନାହିଁ।',
      'linkedPatients': 'ଲିଙ୍କ ହୋଇଥିବା ରୋଗୀ',
      'noPatients': 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ରୋଗୀ ଲିଙ୍କ ହୋଇନାହାନ୍ତି।',
      'patientDetails': 'ରୋଗୀଙ୍କ ବିବରଣୀ',
      'addPatient': 'ନୂଆ ରୋଗୀ ଯୋଗ କରନ୍ତୁ',
      'editPatient': 'ରୋଗୀ ସମ୍ପାଦନ କରନ୍ତୁ',
      'patientName': 'ରୋଗୀଙ୍କ ନାମ',
      'savePatient': 'ରୋଗୀ ସେଭ୍ କରନ୍ତୁ',
      'cancel': 'ବାତିଲ୍',
      'query': 'ପ୍ରଶ୍ନ',
      'reply': 'ଉତ୍ତର',
      'sendReply': 'ଉତ୍ତର ପଠାନ୍ତୁ',
      'back': 'ପଛକୁ',
    },
  };

  static String t(String key) {
    return translations[AppSettings.language]?[key] ??
        translations['English']![key] ??
        key;
  }
}

// ============================================================
// MAIN APP
// ============================================================

class SehatBuddy extends StatefulWidget {
  const SehatBuddy({super.key});

  @override
  State<SehatBuddy> createState() => _SehatBuddyState();

  static void changeLanguage(String value) {
    AppSettings.changeLanguage(value);
  }

  static void toggleTheme() {
    AppSettings.toggleTheme();
  }
}

class _SehatBuddyState extends State<SehatBuddy> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppSettings.settingsNotifier,
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SehatBuddy',
          themeMode: AppSettings.themeMode,

          theme: ThemeData(
            brightness: Brightness.light,
            colorSchemeSeed: Colors.green,
            useMaterial3: true,
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorSchemeSeed: Colors.green,
            useMaterial3: true,
          ),

          home: const LanguageScreen(),
        );
      },
    );
  }
}

// ============================================================
// INITIAL LANGUAGE SCREEN
// ============================================================

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String selectedLanguage;

  @override
  void initState() {
    super.initState();
    selectedLanguage = AppSettings.language;
  }

  void changeLanguage(String? value) {
    if (value == null) return;

    setState(() {
      selectedLanguage = value;
    });

    AppSettings.changeLanguage(value);
  }

  void continueToApp() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginChoiceScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // ==================================================
              // APP NAME
              // ==================================================

              const Text(
                'Nirāmaya',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 15),

              // ==================================================
              // APP ICON
              // ==================================================

              const Icon(
                Icons.health_and_safety,
                size: 85,
                color: Colors.green,
              ),

              const SizedBox(height: 25),

              // ==================================================
              // CHOOSE LANGUAGE
              // ==================================================

              Text(
                AppText.t('chooseLanguage'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // ==================================================
              // LANGUAGE DROPDOWN
              // ==================================================

              DropdownButtonFormField<String>(
                initialValue: selectedLanguage,

                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(
                    Icons.translate,
                  ),
                ),

                items: const [
                  DropdownMenuItem(
                    value: 'English',
                    child: Text('English'),
                  ),

                  DropdownMenuItem(
                    value: 'Hindi',
                    child: Text('हिन्दी'),
                  ),

                  DropdownMenuItem(
                    value: 'Bengali',
                    child: Text('বাংলা'),
                  ),

                  DropdownMenuItem(
                    value: 'Odia',
                    child: Text('ଓଡ଼ିଆ'),
                  ),
                ],

                onChanged: changeLanguage,
              ),

              const SizedBox(height: 30),

              // ==================================================
              // CONTINUE BUTTON
              // ==================================================

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: continueToApp,
                  child: Text(
                    AppText.t('continue'),
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ============================================================
// CHANGE LANGUAGE SCREEN
// ============================================================

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() =>
      _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState
    extends State<ChangeLanguageScreen> {

  late String selectedLanguage;

  @override
  void initState() {
    super.initState();

    selectedLanguage = AppSettings.language;
  }

  void changeLanguage(String? value) {
    if (value == null) return;

    setState(() {
      selectedLanguage = value;
    });

    AppSettings.changeLanguage(value);

    // Go back to the previous screen
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.t('changeLanguage'),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            // ==================================================
            // APP NAME
            // ==================================================

            const Text(
              'Nirāmaya',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 35),

            // ==================================================
            // LANGUAGE ICON
            // ==================================================

            const Icon(
              Icons.language,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 25),

            // ==================================================
            // CHOOSE LANGUAGE TEXT
            // ==================================================

            Text(
              AppText.t('chooseLanguage'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // ==================================================
            // LANGUAGE DROPDOWN
            // ==================================================

            DropdownButtonFormField<String>(
              initialValue: selectedLanguage,

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(
                  Icons.translate,
                ),
              ),

              items: const [

                DropdownMenuItem(
                  value: 'English',
                  child: Text('English'),
                ),

                DropdownMenuItem(
                  value: 'Hindi',
                  child: Text('हिन्दी'),
                ),

                DropdownMenuItem(
                  value: 'Bengali',
                  child: Text('বাংলা'),
                ),

                DropdownMenuItem(
                  value: 'Odia',
                  child: Text('ଓଡ଼ିଆ'),
                ),

              ],

              onChanged: changeLanguage,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// LOGIN CHOICE SCREEN
// ============================================================

class LoginChoiceScreen extends StatelessWidget {
  const LoginChoiceScreen({super.key});

  void openPatient(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PatientProfileScreen(),
      ),
    );
  }

  void openProfessional(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const HealthcareProfessionalLoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppText.t('loginAs')),
        actions: [
          IconButton(
            tooltip: AppText.t('theme'),
            onPressed: SehatBuddy.toggleTheme,
            icon: Icon(
              AppSettings.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.health_and_safety,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 30),

            Text(
              AppText.t('loginAs'),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 65,
              child: ElevatedButton.icon(
                onPressed: () {
                  openProfessional(context);
                },
                icon: const Icon(
                  Icons.medical_services,
                  size: 30,
                ),
                label: Text(
                  AppText.t('healthcareProfessional'),
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 65,
              child: OutlinedButton.icon(
                onPressed: () {
                  openPatient(context);
                },
                icon: const Icon(
                  Icons.person,
                  size: 30,
                ),
                label: Text(
                  AppText.t('patient'),
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HEALTHCARE PROFESSIONAL LOGIN
// ============================================================

class HealthcareProfessionalLoginScreen
    extends StatefulWidget {
  const HealthcareProfessionalLoginScreen({super.key});

  @override
  State<HealthcareProfessionalLoginScreen> createState() =>
      _HealthcareProfessionalLoginScreenState();
}

class _HealthcareProfessionalLoginScreenState
    extends State<HealthcareProfessionalLoginScreen> {
  final TextEditingController registrationController =
      TextEditingController();

  @override
  void dispose() {
    registrationController.dispose();
    super.dispose();
  }

  void login() {
    final registrationNumber =
        registrationController.text.trim();

    if (registrationNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppText.t('invalidRegistration'),
          ),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            HealthcareProfessionalDashboard(
          registrationNumber: registrationNumber,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.t('professionalLogin'),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.medical_services,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 30),

            Text(
              AppText.t('professionalLogin'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: registrationController,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(
                  Icons.badge,
                ),
                labelText:
                    AppText.t('registrationNumber'),
                hintText:
                    AppText.t(
                  'enterRegistrationNumber',
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: login,
                icon: const Icon(Icons.login),
                label: Text(
                  AppText.t('loginAs'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// PATIENT PROFILE SCREEN
// ============================================================

class PatientProfileScreen extends StatefulWidget {
  const PatientProfileScreen({super.key});

  @override
  State<PatientProfileScreen> createState() =>
      _PatientProfileScreenState();
}

class _PatientProfileScreenState
    extends State<PatientProfileScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController ageController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  void continueToDashboard() {
    final String name =
        nameController.text.trim();

    final int age =
        int.tryParse(ageController.text.trim()) ?? 0;

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppText.t('invalidName'),
          ),
        ),
      );
      return;
    }

    if (age <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppText.t('invalidAge'),
          ),
        ),
      );
      return;
    }

    Widget nextScreen;

    if (age <= 12) {
      nextScreen = KidsHomeScreen(
        patientName: name,
        patientAge: age,
      );
    } else if (age <= 59) {
      nextScreen = AdultHomeScreen(
        patientName: name,
        patientAge: age,
      );
    } else {
      nextScreen = ElderHomeScreen(
        patientName: name,
        patientAge: age,
      );
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => nextScreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.t('patientLogin'),
        ),
        actions: [
          IconButton(
            onPressed: SehatBuddy.toggleTheme,
            icon: Icon(
              AppSettings.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              AppText.t('patientLogin'),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              AppText.t('yourName'),
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border:
                    const OutlineInputBorder(),
                hintText:
                    AppText.t('enterName'),
                prefixIcon:
                    const Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              AppText.t('yourAge'),
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: ageController,
              keyboardType:
                  TextInputType.number,
              decoration: InputDecoration(
                border:
                    const OutlineInputBorder(),
                hintText:
                    AppText.t('enterAge'),
                prefixIcon:
                    const Icon(Icons.cake),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed:
                    continueToDashboard,
                child: Text(
                  AppText.t('continue'),
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// PATIENT DATA
// ============================================================

class PatientData {
  String name;
  int age;
  String category;

  String sleep;
  String water;
  String bloodPressure;
  String heartRate;
  String bloodSugar;
  String weight;

  String doctor;
  String diagnosis;
  String prescription;

  PatientData({
    required this.name,
    required this.age,
    required this.category,
    this.sleep = '7.5 hrs',
    this.water = '2.1 L',
    this.bloodPressure = '120/80',
    this.heartRate = '72 BPM',
    this.bloodSugar = '98 mg/dL',
    this.weight = '68 kg',
    this.doctor = 'Dr. Ananya Sharma',
    this.diagnosis = 'General health check-up',
    this.prescription =
        'Continue prescribed medicines',
  });
}

// ============================================================
// SAMPLE PATIENTS
// ============================================================

List<PatientData> professionalPatients = [
  PatientData(
    name: 'Rahul Kumar',
    age: 35,
    category: 'Adult',
    sleep: '7 hrs',
    water: '2 L',
    bloodPressure: '118/78',
    heartRate: '70 BPM',
    bloodSugar: '95 mg/dL',
    weight: '70 kg',
  ),
  PatientData(
    name: 'Ananya Das',
    age: 10,
    category: 'Child',
    sleep: '9 hrs',
    water: '1.5 L',
    bloodPressure: '110/70',
    heartRate: '82 BPM',
    bloodSugar: '92 mg/dL',
    weight: '32 kg',
  ),
];

// ============================================================
// SAMPLE QUERIES
// ============================================================

class PatientQuery {
  final String patientName;
  final String question;
  bool answered;

  PatientQuery({
    required this.patientName,
    required this.question,
    this.answered = false,
  });
}

final List<PatientQuery> patientQueries = [
  PatientQuery(
    patientName: 'Rahul Kumar',
    question:
        'I have been feeling tired since yesterday. What should I do?',
  ),
];

// ============================================================
// HEALTHCARE PROFESSIONAL DASHBOARD
// ============================================================

class HealthcareProfessionalDashboard
    extends StatefulWidget {
  final String registrationNumber;

  const HealthcareProfessionalDashboard({
    super.key,
    required this.registrationNumber,
  });

  @override
  State<HealthcareProfessionalDashboard> createState() =>
      _HealthcareProfessionalDashboardState();
}

class _HealthcareProfessionalDashboardState
    extends State<HealthcareProfessionalDashboard> {
  void openPatient(PatientData patient) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ProfessionalPatientDetailsScreen(
          patient: patient,
        ),
      ),
    );
  }

  void addPatient() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddEditPatientScreen(),
      ),
    ).then((result) {
      if (result is PatientData) {
        setState(() {
          professionalPatients.add(result);
        });
      }
    });
  }

  void editPatient(PatientData patient) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AddEditPatientScreen(
          patient: patient,
        ),
      ),
    ).then((result) {
      if (result is PatientData) {
        setState(() {});
      }
    });
  }

  void openQuery(PatientQuery query) {
    showDialog(
      context: context,
      builder: (_) {
        final TextEditingController replyController =
            TextEditingController();

        return AlertDialog(
          title: Text(
            '${AppText.t('query')} - ${query.patientName}',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(query.question),

              const SizedBox(height: 20),

              TextField(
                controller: replyController,
                maxLines: 3,
                decoration: InputDecoration(
                  border:
                      const OutlineInputBorder(),
                  labelText:
                      AppText.t('reply'),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child:
                  Text(AppText.t('cancel')),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  query.answered = true;
                });

                Navigator.pop(context);
              },
              child:
                  Text(AppText.t('sendReply')),
            ),
          ],
        );
      },
    );
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginChoiceScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.t('professionalDashboard'),
        ),
        actions: [
          IconButton(
            tooltip: AppText.t('theme'),
            onPressed: SehatBuddy.toggleTheme,
            icon: Icon(
              AppSettings.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),

          IconButton(
            tooltip: AppText.t('logout'),
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: addPatient,
        icon: const Icon(Icons.person_add),
        label: Text(
          AppText.t('addPatient'),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // REGISTRATION NUMBER
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(
                    Icons.medical_services,
                  ),
                ),
                title: Text(
                  AppText.t(
                    'healthcareProfessional',
                  ),
                ),
                subtitle: Text(
                  '${AppText.t('registrationNumber')}: ${widget.registrationNumber}',
                ),
              ),
            ),

            const SizedBox(height: 25),

            // CURRENT QUERIES
            Text(
              '📩 ${AppText.t('currentQueries')}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (patientQueries
                .where((q) => !q.answered)
                .isEmpty)
              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      AppText.t('noQueries'),
                    ),
                  ),
                ),
              )
            else
              ...patientQueries
                  .where((q) => !q.answered)
                  .map(
                    (query) => Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(
                            Icons.question_mark,
                          ),
                        ),
                        title: Text(
                          query.patientName,
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        subtitle:
                            Text(query.question),
                        trailing:
                            const Icon(
                          Icons.arrow_forward_ios,
                        ),
                        onTap: () =>
                            openQuery(query),
                      ),
                    ),
                  ),

            const SizedBox(height: 30),

            // LINKED PATIENTS
            Text(
              '👥 ${AppText.t('linkedPatients')}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (professionalPatients.isEmpty)
              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.all(20),
                  child: Center(
                    child: Text(
                      AppText.t('noPatients'),
                    ),
                  ),
                ),
              )
            else
              ...professionalPatients.map(
                (patient) => Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        patient.name[0]
                            .toUpperCase(),
                      ),
                    ),
                    title: Text(
                      patient.name,
                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${patient.age} years • ${patient.category}',
                    ),
                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip:
                              AppText.t(
                            'editPatient',
                          ),
                          onPressed: () {
                            editPatient(
                              patient,
                            );
                          },
                          icon: const Icon(
                            Icons.edit,
                          ),
                        ),
                        const Icon(
                          Icons
                              .arrow_forward_ios,
                        ),
                      ],
                    ),
                    onTap: () {
                      openPatient(patient);
                    },
                  ),
                ),
              ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// PROFESSIONAL PATIENT DETAILS
// ============================================================

class ProfessionalPatientDetailsScreen
    extends StatelessWidget {
  final PatientData patient;

  const ProfessionalPatientDetailsScreen({
    super.key,
    required this.patient,
  });

  Widget detailCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.green,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.t('patientDetails'),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 55,
              child: Text(
                patient.name[0]
                    .toUpperCase(),
                style: const TextStyle(
                  fontSize: 40,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              patient.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              '${patient.age} years • ${patient.category}',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            Align(
              alignment:
                  Alignment.centerLeft,
              child: Text(
                '🩺 ${AppText.t('healthOverview')}',
                style:
                    const TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            detailCard(
              icon: Icons.bedtime,
              title: AppText.t('sleep'),
              value: patient.sleep,
            ),

            detailCard(
              icon: Icons.water_drop,
              title: AppText.t('water'),
              value: patient.water,
            ),

            detailCard(
              icon: Icons.favorite,
              title:
                  AppText.t('bloodPressure'),
              value:
                  patient.bloodPressure,
            ),

            detailCard(
              icon: Icons.monitor_heart,
              title:
                  AppText.t('heartRate'),
              value: patient.heartRate,
            ),

            detailCard(
              icon: Icons.bloodtype,
              title:
                  AppText.t('bloodSugar'),
              value:
                  patient.bloodSugar,
            ),

            detailCard(
              icon:
                  Icons.monitor_weight,
              title:
                  AppText.t('weight'),
              value: patient.weight,
            ),

            const SizedBox(height: 20),

            Align(
              alignment:
                  Alignment.centerLeft,
              child: Text(
                '👨‍⚕️ ${AppText.t('doctorReport')}',
                style:
                    const TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            detailCard(
              icon:
                  Icons.medical_services,
              title:
                  AppText.t('doctor'),
              value: patient.doctor,
            ),

            detailCard(
              icon: Icons.assignment,
              title:
                  AppText.t('diagnosis'),
              value:
                  patient.diagnosis,
            ),

            detailCard(
              icon: Icons.medication,
              title:
                  AppText.t('prescription'),
              value:
                  patient.prescription,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ADD / EDIT PATIENT
// ============================================================

class AddEditPatientScreen
    extends StatefulWidget {
  final PatientData? patient;

  const AddEditPatientScreen({
    super.key,
    this.patient,
  });

  @override
  State<AddEditPatientScreen> createState() =>
      _AddEditPatientScreenState();
}

class _AddEditPatientScreenState
    extends State<AddEditPatientScreen> {
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController categoryController;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
      text: widget.patient?.name ?? '',
    );

    ageController =
        TextEditingController(
      text: widget.patient?.age.toString() ?? '',
    );

    categoryController =
        TextEditingController(
      text: widget.patient?.category ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  void savePatient() {
    final name =
        nameController.text.trim();

    final age =
        int.tryParse(
              ageController.text.trim(),
            ) ??
            0;

    final category =
        categoryController.text.trim();

    if (name.isEmpty || age <= 0) {
      return;
    }

    if (widget.patient != null) {
      widget.patient!.name = name;
      widget.patient!.age = age;
      widget.patient!.category =
          category.isEmpty
              ? 'Adult'
              : category;

      Navigator.pop(
        context,
        widget.patient,
      );

      return;
    }

    final patient = PatientData(
      name: name,
      age: age,
      category: category.isEmpty
          ? 'Adult'
          : category,
    );

    Navigator.pop(
      context,
      patient,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool editing =
        widget.patient != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editing
              ? AppText.t('editPatient')
              : AppText.t('addPatient'),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border:
                    const OutlineInputBorder(),
                labelText:
                    AppText.t('patientName'),
                prefixIcon:
                    const Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: ageController,
              keyboardType:
                  TextInputType.number,
              decoration: InputDecoration(
                border:
                    const OutlineInputBorder(),
                labelText:
                    AppText.t('yourAge'),
                prefixIcon:
                    const Icon(Icons.cake),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  categoryController,
              decoration:
                  const InputDecoration(
                border:
                    OutlineInputBorder(),
                labelText: 'Category',
                hintText:
                    'Child / Adult / Elder',
                prefixIcon:
                    Icon(Icons.category),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: savePatient,
                icon: const Icon(
                  Icons.save,
                ),
                label: Text(
                  AppText.t(
                    'savePatient',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// MEDICINE DATA
// ============================================================

class MedicineData {
  final String name;
  final TimeOfDay time;

  MedicineData({
    required this.name,
    required this.time,
  });
}

class MedicineHistoryData {
  final String medicineName;
  final TimeOfDay time;
  final bool taken;

  MedicineHistoryData({
    required this.medicineName,
    required this.time,
    required this.taken,
  });
}

// ============================================================
// HEALTH OVERVIEW
// ============================================================

class HealthOverview extends StatelessWidget {
  const HealthOverview({super.key});

  Widget healthCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(15),
        child: Column(
          children: [
            Icon(
              icon,
              size: 35,
              color: Colors.green,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style:
                  const TextStyle(
                fontSize: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          '🩺 ${AppText.t('healthOverview')}',
          style: const TextStyle(
            fontSize: 24,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            healthCard(
              icon: Icons.bedtime,
              title:
                  AppText.t('sleep'),
              value: '7.5 hrs',
            ),
            healthCard(
              icon:
                  Icons.water_drop,
              title:
                  AppText.t('water'),
              value: '2.1 L',
            ),
            healthCard(
              icon: Icons.favorite,
              title:
                  AppText.t(
                'bloodPressure',
              ),
              value: '120/80',
            ),
            healthCard(
              icon:
                  Icons.monitor_heart,
              title:
                  AppText.t(
                'heartRate',
              ),
              value: '72 BPM',
            ),
            healthCard(
              icon: Icons.bloodtype,
              title:
                  AppText.t(
                'bloodSugar',
              ),
              value: '98 mg/dL',
            ),
            healthCard(
              icon:
                  Icons.monitor_weight,
              title:
                  AppText.t('weight'),
              value: '68 kg',
            ),
          ],
        ),
      ],
    );
  }
}

// ============================================================
// DOCTOR REPORT
// ============================================================

class DoctorReportCard
    extends StatelessWidget {
  const DoctorReportCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          '👨‍⚕️ ${AppText.t('doctorReport')}',
          style: const TextStyle(
            fontSize: 24,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Card(
          elevation: 3,
          child: Padding(
            padding:
                const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding:
                      EdgeInsets.zero,
                  leading:
                      const CircleAvatar(
                    radius: 28,
                    child: Icon(
                      Icons
                          .medical_services,
                    ),
                  ),
                  title: Text(
                    AppText.t(
                      'doctor',
                    ),
                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle:
                      const Text(
                    'Dr. Ananya Sharma',
                  ),
                ),

                const Divider(),

                ListTile(
                  contentPadding:
                      EdgeInsets.zero,
                  leading:
                      const Icon(
                    Icons
                        .calendar_month,
                  ),
                  title: Text(
                    AppText.t(
                      'lastVisit',
                    ),
                  ),
                  subtitle:
                      const Text(
                    '15 August 2026',
                  ),
                ),

                ListTile(
                  contentPadding:
                      EdgeInsets.zero,
                  leading:
                      const Icon(
                    Icons.assignment,
                  ),
                  title: Text(
                    AppText.t(
                      'diagnosis',
                    ),
                  ),
                  subtitle:
                      const Text(
                    'General health check-up',
                  ),
                ),

                ListTile(
                  contentPadding:
                      EdgeInsets.zero,
                  leading:
                      const Icon(
                    Icons.medication,
                  ),
                  title: Text(
                    AppText.t(
                      'prescription',
                    ),
                  ),
                  subtitle:
                      const Text(
                    'Continue prescribed medicines',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// MEDICINE SCREEN
// ============================================================

class MedicineScreen
    extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() =>
      _MedicineScreenState();
}

class _MedicineScreenState
    extends State<MedicineScreen> {
  final TextEditingController medicineController =
      TextEditingController();

  TimeOfDay selectedTime =
      const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  @override
  void dispose() {
    medicineController.dispose();
    super.dispose();
  }

  Future<void> selectTime() async {
    final TimeOfDay? picked =
        await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  Future<void> saveMedicine() async {
    final name =
        medicineController.text.trim();

    if (name.isEmpty) {
      return;
    }

    try {
      await NotificationService
          .scheduleMedicineNotification(
        medicineName: name,
        hour: selectedTime.hour,
        minute: selectedTime.minute,
      );
    } catch (_) {}

    if (!mounted) return;

    Navigator.pop(
      context,
      MedicineData(
        name: name,
        time: selectedTime,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(AppText.t(
          'addMedicine',
        )),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              AppText.t(
                'medicineName',
              ),
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller:
                  medicineController,
              decoration:
                  const InputDecoration(
                border:
                    OutlineInputBorder(),
                prefixIcon:
                    Icon(
                  Icons.medication,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              AppText.t(
                'medicineTime',
              ),
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 8),

            InkWell(
              onTap: selectTime,
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.all(
                  18,
                ),
                decoration:
                    BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    8,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color:
                          Colors.green,
                    ),
                    const SizedBox(
                      width: 15,
                    ),
                    Text(
                      selectedTime
                          .format(
                        context,
                      ),
                      style:
                          const TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child:
                  ElevatedButton.icon(
                onPressed:
                    saveMedicine,
                icon: const Icon(
                  Icons.save,
                ),
                label: Text(
                  AppText.t(
                    'saveMedicine',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// MEDICINE HISTORY
// ============================================================

class MedicineHistoryScreen
    extends StatelessWidget {
  final List<MedicineHistoryData>
      history;

  const MedicineHistoryScreen({
    super.key,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(AppText.t(
          'history',
        )),
      ),
      body: history.isEmpty
          ? const Center(
              child: Text(
                'No medicine history yet.',
                style:
                    TextStyle(
                  fontSize: 18,
                ),
              ),
            )
          : ListView.builder(
              padding:
                  const EdgeInsets.all(
                16,
              ),
              itemCount:
                  history.length,
              itemBuilder:
                  (context, index) {
                final item =
                    history[index];

                return Card(
                  child: ListTile(
                    leading:
                        CircleAvatar(
                      backgroundColor:
                          item.taken
                              ? Colors.green
                              : Colors.red,
                      child: Icon(
                        item.taken
                            ? Icons.check
                            : Icons.close,
                        color:
                            Colors.white,
                      ),
                    ),
                    title: Text(
                      item.medicineName,
                    ),
                    subtitle:
                        Text(
                      item.time
                          .format(
                        context,
                      ),
                    ),
                    trailing:
                        Text(
                      item.taken
                          ? 'Taken'
                          : 'Missed',
                    ),
                  ),
                );
              },
            ),
    );
  }
}


// ============================================================
// PROFILE SCREEN
// ============================================================

class ProfileScreen
    extends StatelessWidget {
  final String patientName;
  final int patientAge;

  const ProfileScreen({
    super.key,
    required this.patientName,
    required this.patientAge,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(AppText.t(
          'profile',
        )),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              child: Icon(
                Icons.person,
                size: 60,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: ListTile(
                leading:
                    const Icon(
                  Icons.person,
                ),
                title: Text(
                  AppText.t(
                    'yourName',
                  ),
                ),
                subtitle:
                    Text(patientName),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                    const Icon(
                  Icons.cake,
                ),
                title: Text(
                  AppText.t(
                    'yourAge',
                  ),
                ),
                subtitle:
                    Text('$patientAge'),
              ),
            ),

            Card(
              child: ListTile(
                leading:
                    const Icon(
                  Icons.language,
                ),
                title: Text(
                  AppText.t(
                    'chooseLanguage',
                  ),
                ),
                subtitle: Text(
                  AppSettings.language,
                ),
                trailing:
                    const Icon(
                  Icons.arrow_forward_ios,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const ChangeLanguageScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HELP DESK
// ============================================================

class HelpDeskScreen
    extends StatelessWidget {
  const HelpDeskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(AppText.t(
          'helpdesk',
        )),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.support_agent,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 25),

            Text(
              AppText.t(
                'contactHelpdesk',
              ),
              style:
                  const TextStyle(
                fontSize: 25,
                fontWeight:
                    FontWeight.bold,
              ),
              textAlign:
                  TextAlign.center,
            ),

            const SizedBox(height: 15),

            Text(
              AppText.t(
                'helpMessage',
              ),
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child:
                  ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Support contact feature will be connected soon.',
                      ),
                    ),
                  );
                },
                icon:
                    const Icon(
                  Icons.support_agent,
                ),
                label: Text(
                  AppText.t(
                    'callHelpdesk',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HEALTH TIPS
// ============================================================

void showHealthTips(
    BuildContext context) {
  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: Text(
          AppText.t(
            'dailyTips',
          ),
        ),
        content: const Text(
          '• Drink enough water.\n\n'
          '• Take medicines on time.\n\n'
          '• Eat healthy food.\n\n'
          '• Exercise regularly.\n\n'
          '• Get enough sleep.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child:
                Text(AppText.t(
              'close',
            )),
          ),
        ],
      );
    },
  );
}

// ============================================================
// EMERGENCY
// ============================================================

void showEmergency(
    BuildContext context) {
  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: Text(
          '🚨 ${AppText.t('emergency')}',
        ),
        content: const Text(
          'For a real emergency, please call 108 or contact your local emergency service immediately.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child:
                Text(AppText.t(
              'close',
            )),
          ),
        ],
      );
    },
  );
}

// ============================================================
// BASE HOME DASHBOARD
// ============================================================

class HomeDashboard
    extends StatefulWidget {
  final String patientName;
  final int patientAge;
  final String title;

  const HomeDashboard({
    super.key,
    required this.patientName,
    required this.patientAge,
    required this.title,
  });

  @override
  State<HomeDashboard> createState() =>
      _HomeDashboardState();
}

class _HomeDashboardState
    extends State<HomeDashboard> {
  bool medicineTaken = false;

  String medicineName =
      'No medicine added';

  TimeOfDay medicineTime =
      const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  final List<MedicineHistoryData>
      medicineHistory = [];

  Future<void> openMedicineSetup() async {
    final result =
        await Navigator.push<MedicineData>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const MedicineScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        medicineName =
            result.name;
        medicineTime =
            result.time;
        medicineTaken = false;
      });
    }
  }

  Future<void> speakReminder() async {
    if (medicineName ==
        'No medicine added') {
      return;
    }

    await speakMedicineReminder(
      medicineName,
    );
  }

  void markMedicineTaken() {
    if (medicineName ==
        'No medicine added') {
      return;
    }

    setState(() {
      medicineTaken = true;

      medicineHistory.add(
        MedicineHistoryData(
          medicineName:
              medicineName,
          time: medicineTime,
          taken: true,
        ),
      );
    });
  }

  void openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            MedicineHistoryScreen(
          history:
              medicineHistory,
        ),
      ),
    );
  }

  void openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ProfileScreen(
          patientName:
              widget.patientName,
          patientAge:
              widget.patientAge,
        ),
      ),
    );
  }

  void openHelpdesk() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const HelpDeskScreen(),
      ),
    );
  }

  void callAmbulance() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      const SnackBar(
        content: Text(
          'Ambulance number: 108',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.title),
        actions: [
          IconButton(
            tooltip:
                AppText.t('theme'),
            onPressed:
                SehatBuddy.toggleTheme,
            icon: Icon(
              AppSettings.themeMode ==
                      ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),

          IconButton(
            tooltip:
                AppText.t('profile'),
            onPressed:
                openProfile,
            icon:
                const Icon(
              Icons.person,
            ),
          ),

          IconButton(
            tooltip:
                AppText.t('helpdesk'),
            onPressed:
                openHelpdesk,
            icon:
                const Icon(
              Icons.support_agent,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              '👋 ${AppText.t('hello')}, ${widget.patientName}!',
              style:
                  const TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              AppText.t(
                'healthCompanion',
              ),
              style:
                  const TextStyle(
                fontSize: 17,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            const HealthOverview(),

            const SizedBox(height: 30),

            const DoctorReportCard(),

            const SizedBox(height: 30),

            Text(
              '💊 ${AppText.t('medicine')}',
              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 3,
              child: Padding(
                padding:
                    const EdgeInsets.all(
                  18,
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.medication,
                      size: 65,
                      color: Colors.green,
                    ),

                    const SizedBox(
                        height: 10),

                    Text(
                      medicineName,
                      style:
                          const TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 5),

                    Text(
                      'Time: ${medicineTime.format(context)}',
                    ),

                    const SizedBox(
                        height: 18),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 48,
                      child:
                          ElevatedButton
                              .icon(
                        onPressed:
                            medicineName ==
                                    'No medicine added'
                                ? null
                                : speakReminder,
                        icon:
                            const Icon(
                          Icons.volume_up,
                        ),
                        label:
                            Text(
                          AppText.t(
                            'listen',
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 48,
                      child:
                          ElevatedButton
                              .icon(
                        onPressed:
                            markMedicineTaken,
                        icon: Icon(
                          medicineTaken
                              ? Icons
                                  .check_circle
                              : Icons.check,
                        ),
                        label:
                            Text(
                          medicineTaken
                              ? AppText.t(
                                  'medicineTaken',
                                )
                              : AppText.t(
                                  'taken',
                                ),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 48,
                      child:
                          OutlinedButton
                              .icon(
                        onPressed:
                            openMedicineSetup,
                        icon:
                            const Icon(
                          Icons.edit,
                        ),
                        label:
                            Text(
                          AppText.t(
                            'changeMedicine',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  OutlinedButton.icon(
                onPressed:
                    openHistory,
                icon:
                    const Icon(
                  Icons.history,
                ),
                label:
                    Text(
                  AppText.t(
                    'history',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              '📅 ${AppText.t('appointment')}',
              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child:
                  ExpansionTile(
                leading:
                    const Icon(
                  Icons.calendar_month,
                  size: 40,
                ),
                title:
                    Text(
                  AppText.t(
                    'appointment',
                  ),
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle:
                    const Text(
                  'Tomorrow • 10:00 AM',
                ),
                children: [
                  ListTile(
                    leading:
                        const Icon(
                      Icons.person,
                    ),
                    title:
                        Text(
                      AppText.t(
                        'doctor',
                      ),
                    ),
                    subtitle:
                        const Text(
                      'Dr. Ananya Sharma',
                    ),
                  ),
                  const ListTile(
                    leading:
                        Icon(
                      Icons.location_on,
                    ),
                    title:
                        Text(
                      'Location',
                    ),
                    subtitle:
                        Text(
                      'City Health Clinic',
                    ),
                  ),
                  ListTile(
                    leading:
                        const Icon(
                      Icons.medical_information,
                    ),
                    title:
                        Text(
                      AppText.t(
                        'diagnosis',
                      ),
                    ),
                    subtitle:
                        const Text(
                      'General health check-up',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Text(
              '🩺 ${AppText.t('healthTips')}',
              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child:
                  ListTile(
                leading:
                    const Icon(
                  Icons
                      .health_and_safety,
                  size: 42,
                ),
                title:
                    Text(
                  AppText.t(
                    'dailyTips',
                  ),
                ),
                subtitle:
                    const Text(
                  'Simple tips for a healthier life',
                ),
                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios,
                ),
                onTap: () {
                  showHealthTips(
                    context,
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            Text(
              '🚨 ${AppText.t('emergency')}',
              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width:
                  double.infinity,
              height: 58,
              child:
                  ElevatedButton.icon(
                onPressed:
                    callAmbulance,
                icon:
                    const Icon(
                  Icons.phone,
                  size: 28,
                ),
                label:
                    Text(
                  AppText.t(
                    'ambulance',
                  ),
                  style:
                      const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width:
                  double.infinity,
              height: 50,
              child:
                  OutlinedButton(
                onPressed: () {
                  showEmergency(
                    context,
                  );
                },
                child:
                    Text(
                  AppText.t(
                    'emergency',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child:
                  ListTile(
                leading:
                    const Icon(
                  Icons.support_agent,
                  size: 40,
                ),
                title:
                    Text(
                  AppText.t(
                    'helpdesk',
                  ),
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                subtitle:
                    Text(
                  AppText.t(
                    'helpMessage',
                  ),
                ),
                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios,
                ),
                onTap:
                    openHelpdesk,
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// AGE BASED HOME SCREENS
// ============================================================

class AdultHomeScreen
    extends StatelessWidget {
  final String patientName;
  final int patientAge;

  const AdultHomeScreen({
    super.key,
    required this.patientName,
    required this.patientAge,
  });

  @override
  Widget build(BuildContext context) {
    return HomeDashboard(
      patientName:
          patientName,
      patientAge:
          patientAge,
      title:
          AppText.t(
        'adultHealth',
      ),
    );
  }
}

class KidsHomeScreen
    extends StatelessWidget {
  final String patientName;
  final int patientAge;

  const KidsHomeScreen({
    super.key,
    required this.patientName,
    required this.patientAge,
  });

  @override
  Widget build(BuildContext context) {
    return HomeDashboard(
      patientName:
          patientName,
      patientAge:
          patientAge,
      title:
          AppText.t(
        'kidsHealth',
      ),
    );
  }
}

class ElderHomeScreen
    extends StatelessWidget {
  final String patientName;
  final int patientAge;

  const ElderHomeScreen({
    super.key,
    required this.patientName,
    required this.patientAge,
  });

  @override
  Widget build(BuildContext context) {
    return HomeDashboard(
      patientName:
          patientName,
      patientAge:
          patientAge,
      title:
          AppText.t(
        'elderHealth',
      ),
    );
  }
}