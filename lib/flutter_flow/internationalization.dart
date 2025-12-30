import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'hi', 'mr'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? hiText = '',
    String? mrText = '',
  }) =>
      [enText, hiText, mrText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Splash
  {
    'd4xfuuex': {
      'en': 'NeoNurture',
      'hi': 'NeoNurture',
      'mr': 'NeoNurture',
    },
    'zn0rv27r': {
      'en': 'Nurturing newborn care companion',
      'hi': 'नवजात शिशु की देखभाल करने वाला साथी',
      'mr': 'नवजात बाळाचे संगोपन करणारा साथीदार',
    },
    'aj0q7bos': {
      'en': 'Select your language',
      'hi': 'अपनी भाषा का चयन करें',
      'mr': 'तुमची भाषा निवडा',
    },
    'sr5e2qou': {
      'en': 'Continue',
      'hi': 'जारी रखना',
      'mr': 'सुरू ठेवा',
    },
    'dckcf2ix': {
      'en': 'Version 2.0.10',
      'hi': 'संस्करण 1.0',
      'mr': 'आवृत्ती १.०',
    },
  },
  // WelcomePage
  {
    '8cjet330': {
      'en': 'NeoNurture',
      'hi': 'NeoNurture',
      'mr': 'NeoNurture',
    },
    '06l2r2j7': {
      'en': 'Nurturing newborn care companion',
      'hi': 'नवजात शिशु की देखभाल करने वाला साथी',
      'mr': 'नवजात बाळाचे संगोपन करणारा साथीदार',
    },
    '8g5a26sn': {
      'en': 'Get Started',
      'hi': 'शुरू हो जाओ',
      'mr': 'सुरुवात करा',
    },
    'mvlk2x6e': {
      'en': 'Version 2.0.10',
      'hi': 'संस्करण 1.0',
      'mr': 'आवृत्ती १.०',
    },
  },
  // OnboardingIntro_1
  {
    '2xtgwmxz': {
      'en': 'Step 1',
      'hi': 'स्टेप 1',
      'mr': 'पायरी १',
    },
    '9wvc1or4': {
      'en': '1 of 3',
      'hi': '3 में से 1',
      'mr': '३ पैकी १',
    },
    '2vimd0o6': {
      'en': 'Never miss a vaccine ',
      'hi': 'कभी भी कोई टीका न चूकें',
      'mr': 'कधीही लस चुकवू नका',
    },
    'axlh5dbl': {
      'en': 'Personalized reminders & tips for your newborn',
      'hi': 'आपके नवजात शिशु के लिए वैयक्तिकृत अनुस्मारक और सुझाव',
      'mr': 'तुमच्या नवजात बाळासाठी वैयक्तिकृत स्मरणपत्रे आणि टिप्स',
    },
    'xapt6tok': {
      'en': 'Skip',
      'hi': 'छोडना',
      'mr': 'वगळा',
    },
    'oe1ojkk6': {
      'en': 'Next',
      'hi': 'अगला',
      'mr': 'पुढे',
    },
  },
  // OnboardingIntro_2
  {
    'lfmm6ggn': {
      'en': 'Step 2',
      'hi': 'चरण दो',
      'mr': 'पायरी २',
    },
    '5cmc6y3o': {
      'en': '2 of 3',
      'hi': '2 में से 3',
      'mr': '३ पैकी २',
    },
    'on0bhftp': {
      'en': 'Get personalized reminders',
      'hi': 'वैयक्तिकृत अनुस्मारक प्राप्त करें',
      'mr': 'वैयक्तिकृत स्मरणपत्रे मिळवा',
    },
    'uesf05cn': {
      'en': 'Never miss a vaccine for your child',
      'hi': 'अपने बच्चे का कोई भी टीका न चूकें',
      'mr': 'तुमच्या बाळाची लस कधीही चुकवू नका.',
    },
    'h7fwp3dl': {
      'en': 'Skip',
      'hi': 'छोडना',
      'mr': 'वगळा',
    },
    'eyxiz3w0': {
      'en': 'Next',
      'hi': 'अगला',
      'mr': 'पुढे',
    },
  },
  // OnboardingIntro_3
  {
    'yj4jdnb6': {
      'en': 'Step 3',
      'hi': 'चरण 3',
      'mr': 'पायरी ३',
    },
    'sgw896l2': {
      'en': '3 of 3',
      'hi': '3 में से 3',
      'mr': '३ पैकी ३',
    },
    'z0mrn065': {
      'en': 'All set to start your parenting journey',
      'hi': 'अपनी पेरेंटिंग यात्रा शुरू करने के लिए पूरी तरह तैयार',
      'mr': 'तुमचा पालकत्वाचा प्रवास सुरू करण्यासाठी पूर्णपणे सज्ज',
    },
    '4hag1p3q': {
      'en': 'Access personalized support and resources anytime',
      'hi': 'किसी भी समय व्यक्तिगत सहायता और संसाधनों तक पहुँच प्राप्त करें',
      'mr': 'कधीही वैयक्तिकृत समर्थन आणि संसाधने मिळवा',
    },
    'r5ny9zyt': {
      'en': 'Next',
      'hi': 'अगला',
      'mr': 'पुढे',
    },
  },
  // SignUp
  {
    'c03wfrhs': {
      'en': 'Create New User',
      'hi': 'नया उपयोगकर्ता बनाएँ',
      'mr': 'नवीन वापरकर्ता तयार करा',
    },
    'moiz0m53': {
      'en': 'First Name',
      'hi': 'पूरा नाम',
      'mr': 'पूर्ण नाव',
    },
    'm3935vyv': {
      'en': 'Last Name',
      'hi': 'पूरा नाम',
      'mr': 'पूर्ण नाव',
    },
    '8fxv0kjb': {
      'en': 'Email Address',
      'hi': 'ईमेल पता',
      'mr': 'ईमेल पत्ता',
    },
    't5423meg': {
      'en': 'Password',
      'hi': 'पासवर्ड',
      'mr': 'पासवर्ड',
    },
    'xxe1ues9': {
      'en': 'Confirm Password',
      'hi': 'पासवर्ड की पुष्टि कीजिये',
      'mr': 'पासवर्डची पुष्टी करा',
    },
    'a8vkavti': {
      'en': 'Childs Details\n',
      'hi': '',
      'mr': '',
    },
    'fnr9gksc': {
      'en': 'I agree to the Terms of Service and Privacy Policy',
      'hi': 'मैं सेवा की शर्तों और गोपनीयता नीति से सहमत हूँ',
      'mr': 'मी सेवा अटी आणि गोपनीयता धोरणाशी सहमत आहे.',
    },
    'txzu2osc': {
      'en': 'Create User',
      'hi': 'उपयोगकर्ता बनाएँ',
      'mr': 'वापरकर्ता तयार करा',
    },
  },
  // LogInPg
  {
    'af6ng8py': {
      'en': 'Log In ',
      'hi': 'लॉग इन करें',
      'mr': 'लॉग इन करा',
    },
    'y3jhhynr': {
      'en': 'Email Address',
      'hi': 'ईमेल पता',
      'mr': 'ईमेल पत्ता',
    },
    'm39ytisr': {
      'en': 'Password',
      'hi': 'पासवर्ड',
      'mr': 'पासवर्ड',
    },
    '5d15ik97': {
      'en': 'Forget Password',
      'hi': 'पासवर्ड भूल गए',
      'mr': 'पासवर्ड विसरा',
    },
    '9j6akiwf': {
      'en': 'Log In',
      'hi': 'लॉग इन करें',
      'mr': 'लॉग इन करा',
    },
    'n36hfoi1': {
      'en': 'Sign in with Google',
      'hi': 'Google के साथ साइन इन करें',
      'mr': 'गुगल वापरून साइन इन करा',
    },
    's1qvjgab': {
      'en': 'Sign in with Phone',
      'hi': 'फ़ोन से साइन इन करें',
      'mr': 'फोन वापरून साइन इन करा',
    },
    'w9yy8fzi': {
      'en': 'Don\'t have an account?',
      'hi': 'क्या आपके पास खाता नहीं है?',
      'mr': 'खाते नाही का?',
    },
    'n1z6308j': {
      'en': 'Sign Up',
      'hi': 'साइन अप करें',
      'mr': 'साइन अप करा',
    },
  },
  // Profile
  {
    'dz9dr5d0': {
      'en': 'Profile',
      'hi': '',
      'mr': '',
    },
    'jkkufvj4': {
      'en': 'Kaveri',
      'hi': '',
      'mr': '',
    },
    'k4bljy0h': {
      'en': 'Mother',
      'hi': '',
      'mr': '',
    },
    'x0getbxt': {
      'en': 'Contact Information',
      'hi': '',
      'mr': '',
    },
    '75we31m4': {
      'en': 'Email',
      'hi': '',
      'mr': '',
    },
    'r995o1xn': {
      'en': '@gmail.com',
      'hi': '',
      'mr': '',
    },
    'qwoevrsq': {
      'en': 'Phone',
      'hi': '',
      'mr': '',
    },
    'jk8bej16': {
      'en': '+91 725 542 4567',
      'hi': '',
      'mr': '',
    },
    'lcxkyihs': {
      'en': 'Address',
      'hi': '',
      'mr': '',
    },
    'hs3n08iy': {
      'en': 'Pote township',
      'hi': '',
      'mr': '',
    },
    'y5djarti': {
      'en': 'My Babies',
      'hi': '',
      'mr': '',
    },
    '4psvnzps': {
      'en': 'Kaveri',
      'hi': '',
      'mr': '',
    },
    'egg691bb': {
      'en': 'Born: March 15, 2023 • Girl',
      'hi': '',
      'mr': '',
    },
    'rum03kpt': {
      'en': 'Weight: 8.2 lbs • Height: 20 in',
      'hi': '',
      'mr': '',
    },
    'elm4ui7s': {
      'en': 'Aarav',
      'hi': '',
      'mr': '',
    },
    'ofebtmee': {
      'en': 'Born: June 8, 2021 • Boy',
      'hi': '',
      'mr': '',
    },
    '42v1z490': {
      'en': 'Weight: 28 lbs • Height: 34 in',
      'hi': '',
      'mr': '',
    },
    'm6cnkipj': {
      'en': 'Edit Profile',
      'hi': '',
      'mr': '',
    },
    'j961qfty': {
      'en': 'Add Baby',
      'hi': '',
      'mr': '',
    },
    'si6xji1p': {
      'en': 'Preferences',
      'hi': '',
      'mr': '',
    },
    'nzts1bty': {
      'en': 'Push Notifications',
      'hi': '',
      'mr': '',
    },
    '70lotsw4': {
      'en': 'Email Reminders',
      'hi': '',
      'mr': '',
    },
    'lzn4kxbc': {
      'en': 'Language',
      'hi': '',
      'mr': '',
    },
    'ipgoheyv': {
      'en': 'English',
      'hi': '',
      'mr': '',
    },
    '3erfew5c': {
      'en': 'Theme',
      'hi': '',
      'mr': '',
    },
    'oz4whxa3': {
      'en': 'Light',
      'hi': '',
      'mr': '',
    },
    'hbev8xd3': {
      'en': 'Logout',
      'hi': '',
      'mr': '',
    },
  },
  // Notification
  {
    'sd1zmvc0': {
      'en': 'Vaccinated ',
      'hi': '',
      'mr': '',
    },
    'qmbjyxwp': {
      'en': 'Mar 8, 2025',
      'hi': '',
      'mr': '',
    },
    '36cr996i': {
      'en': 'Vaccination Update',
      'hi': '',
      'mr': '',
    },
    'mw2j1u1a': {
      'en': 'Mar 7, 2025',
      'hi': '',
      'mr': '',
    },
    'osafze7d': {
      'en': 'Check-in evaluated',
      'hi': '',
      'mr': '',
    },
    'i5q1qfh9': {
      'en': 'Mar 6, 2025',
      'hi': '',
      'mr': '',
    },
    'nm0fgo2z': {
      'en': 'New Reminder added to your calendar',
      'hi': '',
      'mr': '',
    },
    'hybxn3h2': {
      'en': 'Mar 6, 2025',
      'hi': '',
      'mr': '',
    },
    'h8zpczo0': {
      'en': 'Profile Modified',
      'hi': '',
      'mr': '',
    },
    'zpdlas9r': {
      'en': 'Mar 5, 2025',
      'hi': '',
      'mr': '',
    },
    '3pceuref': {
      'en': 'Notifications',
      'hi': '',
      'mr': '',
    },
    'j2dnm424': {
      'en': 'Home',
      'hi': 'घर',
      'mr': 'मुखपृष्ठ',
    },
  },
  // AddNeBaby
  {
    'etpey69t': {
      'en': 'Add Baby',
      'hi': '',
      'mr': '',
    },
    's3f7ng9d': {
      'en': 'Baby\'s Name',
      'hi': '',
      'mr': '',
    },
    '2hml292d': {
      'en': 'Enter baby\'s name',
      'hi': '',
      'mr': '',
    },
    'qrb1kmfc': {
      'en': 'Date of Birth',
      'hi': '',
      'mr': '',
    },
    '2r5fjzcc': {
      'en': 'Select date',
      'hi': '',
      'mr': '',
    },
    'mccu8onf': {
      'en': 'Gender',
      'hi': '',
      'mr': '',
    },
    'q6upghwj': {
      'en': 'Select gender',
      'hi': '',
      'mr': '',
    },
    '7kj8x2zf': {
      'en': 'Boy',
      'hi': '',
      'mr': '',
    },
    '99z7k5iv': {
      'en': 'Girl',
      'hi': '',
      'mr': '',
    },
    'kqifhxiz': {
      'en': 'Other',
      'hi': '',
      'mr': '',
    },
    'y1pspyku': {
      'en': 'Birth Weight (kg)',
      'hi': '',
      'mr': '',
    },
    'i7799e2w': {
      'en': '0.0',
      'hi': '',
      'mr': '',
    },
    'a53ne8eb': {
      'en': 'Birth Height (cm)',
      'hi': '',
      'mr': '',
    },
    'zsb42lid': {
      'en': '0.0',
      'hi': '',
      'mr': '',
    },
    'x8ikme4a': {
      'en': 'Notes (Optional)',
      'hi': '',
      'mr': '',
    },
    'v27dfhwp': {
      'en': 'Any additional notes...',
      'hi': '',
      'mr': '',
    },
    'nk2zpsxr': {
      'en': 'Save Baby Profile',
      'hi': '',
      'mr': '',
    },
    '7cqgg4xo': {
      'en': 'Cancel',
      'hi': '',
      'mr': '',
    },
  },
  // SettingPage
  {
    '65gulb2s': {
      'en': 'Settings Page',
      'hi': '',
      'mr': '',
    },
    'juj3m3ho': {
      'en': 'Please evaluate your options below.',
      'hi': '',
      'mr': '',
    },
    '7h5rng4d': {
      'en': 'My Profile',
      'hi': '',
      'mr': '',
    },
    'l999emms': {
      'en': 'Getting Started',
      'hi': '',
      'mr': '',
    },
    'ysb9f93t': {
      'en': 'About Us',
      'hi': '',
      'mr': '',
    },
    'evuqkqq7': {
      'en': 'Help',
      'hi': '',
      'mr': '',
    },
    'sddm789d': {
      'en': 'Privacy Policy',
      'hi': '',
      'mr': '',
    },
    'ym9598ev': {
      'en': 'Terms & Conditions',
      'hi': '',
      'mr': '',
    },
    '1pzfewhb': {
      'en': 'Follow us on',
      'hi': '',
      'mr': '',
    },
    'ujie4pm9': {
      'en': 'App Versions',
      'hi': '',
      'mr': '',
    },
    'zwnj1hw2': {
      'en': 'v2.0.10',
      'hi': '',
      'mr': '',
    },
    'c6mgy647': {
      'en': 'Log Out',
      'hi': '',
      'mr': '',
    },
    'ekod4y9m': {
      'en': 'Home',
      'hi': 'घर',
      'mr': 'मुखपृष्ठ',
    },
  },
  // ID_Choice
  {
    'l3z84tat': {
      'en': 'I am a...',
      'hi': '',
      'mr': '',
    },
    'k6umb315': {
      'en': 'Pregnant',
      'hi': '',
      'mr': '',
    },
    'svrzorpc': {
      'en': 'Mother',
      'hi': '',
      'mr': '',
    },
    'xpazufq5': {
      'en': 'Next',
      'hi': '',
      'mr': '',
    },
  },
  // Applicatio_Home
  {
    'ze7y1cvc': {
      'en': 'Welcome to',
      'hi': 'आपका स्वागत है',
      'mr': 'स्वागत आहे',
    },
    'h36w7830': {
      'en': 'NeoNurture',
      'hi': 'नियोन्यूट्रे',
      'mr': 'निओनर्चर',
    },
    'p7pdsuys': {
      'en': 'Hello, Priya!',
      'hi': 'नमस्ते प्रिया!',
      'mr': 'हॅलो, प्रिया!',
    },
    'ibq9ilfg': {
      'en': 'Let\'s keep Aarav healthy together',
      'hi': 'आइये मिलकर आरव को स्वस्थ रखें',
      'mr': 'चला आरवला एकत्र निरोगी ठेवूया.',
    },
    'zq00c7l0': {
      'en': 'Next: DPT in 3 days',
      'hi': 'अगला: 3 दिनों में डीपीटी',
      'mr': 'पुढील: ३ दिवसांत डीपीटी',
    },
    'puwbwim2': {
      'en': 'Add Reminder',
      'hi': '',
      'mr': '',
    },
    'epxw46g3': {
      'en': 'Health Tips',
      'hi': '',
      'mr': '',
    },
    'xjc2yehb': {
      'en': 'Gov Schemes',
      'hi': '',
      'mr': '',
    },
    'k41u63wa': {
      'en': 'Child ',
      'hi': 'आरव की स्वास्थ्य यात्रा',
      'mr': 'आरवचा आरोग्य प्रवास',
    },
    '9k7ldvgr': {
      'en': 'Add Child',
      'hi': '',
      'mr': '',
    },
    'f3pkrevk': {
      'en': 'Aarav',
      'hi': 'डीपीटी वैक्सीन की देय तिथि',
      'mr': 'डीपीटी लसीकरणाची तारीख',
    },
    'zh6bc2v5': {
      'en': 'Details',
      'hi': '',
      'mr': '',
    },
    'a7ebpmpw': {
      'en': 'Aarav\'s Health Journey',
      'hi': 'आरव की स्वास्थ्य यात्रा',
      'mr': 'आरवचा आरोग्य प्रवास',
    },
    'uh9aoubr': {
      'en': 'View All',
      'hi': 'सभी को देखें',
      'mr': 'सर्व पहा',
    },
    'hv9rgus0': {
      'en': 'DPT Vaccine Due',
      'hi': 'डीपीटी वैक्सीन की देय तिथि',
      'mr': 'डीपीटी लसीकरणाची तारीख',
    },
    '3wuup7le': {
      'en': 'Scheduled for March 15, 2024',
      'hi': '15 मार्च, 2024 के लिए निर्धारित',
      'mr': '१५ मार्च २०२४ रोजी नियोजित',
    },
    'brdbo2jc': {
      'en': 'Book Now',
      'hi': '',
      'mr': '',
    },
    'z67a4gjy': {
      'en': 'All vaccines up to date!',
      'hi': '',
      'mr': '',
    },
    'l3zjnh3y': {
      'en': 'Great job, Kaveri 👏',
      'hi': '',
      'mr': '',
    },
    '2e7i8rjt': {
      'en': 'PM Matru Vandana Yojana',
      'hi': '',
      'mr': '',
    },
    '1o5jao6w': {
      'en': '₹5,000 support for mothers during pregnancy and childbirth.',
      'hi': '',
      'mr': '',
    },
    'qwhm3o36': {
      'en': 'Details',
      'hi': '',
      'mr': '',
    },
    'ym0b45pu': {
      'en': 'Recent Activity',
      'hi': '',
      'mr': '',
    },
    'zu2tspa2': {
      'en': 'DTP2 vaccination marked done',
      'hi': '',
      'mr': '',
    },
    'jgvtswqp': {
      'en': '2 days ago',
      'hi': '',
      'mr': '',
    },
    'fj7pwjzr': {
      'en': 'Added reminder for next scan',
      'hi': '',
      'mr': '',
    },
    'kr56fdva': {
      'en': 'Yesterday',
      'hi': '',
      'mr': '',
    },
    '9thz0dne': {
      'en': 'You\'re doing great, Kaveri! Arjun\'s health is shining 🌟',
      'hi': '',
      'mr': '',
    },
    '20vxm0hv': {
      'en': 'Home',
      'hi': '',
      'mr': '',
    },
    'yb78gwxt': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    'pwfql9j1': {
      'en': 'Tips',
      'hi': '',
      'mr': '',
    },
    'h3mxxu7a': {
      'en': 'Schemes',
      'hi': '',
      'mr': '',
    },
    'dyny6zq8': {
      'en': 'Setting',
      'hi': '',
      'mr': '',
    },
  },
  // HealthTips_1
  {
    'l7ztruz2': {
      'en': 'Creating Healthy Sleep Patterns for Your Baby',
      'hi': '',
      'mr': '',
    },
    '47ev72d4': {
      'en': 'Updated: Sep 15, 2025',
      'hi': '',
      'mr': '',
    },
    'mlt8vxzi': {
      'en':
          'Creating a safe sleep environment is one of the most important steps you can take to protect your baby and reduce the risk of SIDS (Sudden Infant Death Syndrome).',
      'hi': '',
      'mr': '',
    },
    'xpnasg2f': {
      'en': 'Why It\'s Important',
      'hi': '',
      'mr': '',
    },
    'qg83v5v4': {
      'en':
          'Safe sleep practices can reduce the risk of SIDS by up to 50%. When babies sleep on their backs on a firm surface, their airways remain clear and they can breathe easily throughout the night.',
      'hi': '',
      'mr': '',
    },
    '6mscua29': {
      'en':
          'According to pediatricians, babies should sleep on their back for every sleep time - naps and at night - until they are 1 year old.',
      'hi': '',
      'mr': '',
    },
    'iq6kib7t': {
      'en': 'A safe crib setup with firm mattress and fitted sheet',
      'hi': '',
      'mr': '',
    },
    'ltknnetb': {
      'en': 'How to Practice Safe Sleep',
      'hi': '',
      'mr': '',
    },
    '7mghd1xf': {
      'en': 'Always place your baby on their back to sleep',
      'hi': '',
      'mr': '',
    },
    '96vuqmc4': {
      'en': 'Use a firm sleep surface covered by a fitted sheet',
      'hi': '',
      'mr': '',
    },
    'u2sxzvxt': {
      'en': 'Keep the crib bare - no blankets, pillows, or toys',
      'hi': '',
      'mr': '',
    },
    'tok2q9m6': {
      'en': 'Room-share without bed-sharing for the first 6 months',
      'hi': '',
      'mr': '',
    },
    '1igm4037': {
      'en': 'What to Avoid',
      'hi': '',
      'mr': '',
    },
    '0jarlq4y': {
      'en':
          'Never place your baby to sleep on their side or stomach. Avoid soft bedding, bumper pads, and overheating. Don\'t expose your baby to smoke during pregnancy or after birth.',
      'hi': '',
      'mr': '',
    },
    '9jtqrbw6': {
      'en': 'Key Takeaway',
      'hi': '',
      'mr': '',
    },
    'b62jm75w': {
      'en': 'Back sleeping reduces SIDS risk significantly',
      'hi': '',
      'mr': '',
    },
    'h8lf112i': {
      'en': 'Keep the crib simple and bare for safety',
      'hi': '',
      'mr': '',
    },
    '53tjbm7t': {
      'en': 'Room-sharing is safer than bed-sharing',
      'hi': '',
      'mr': '',
    },
    'r0hzjkk5': {
      'en': 'Previous Tip',
      'hi': '',
      'mr': '',
    },
    'dh7irs56': {
      'en': 'Tip 1 of 3',
      'hi': '',
      'mr': '',
    },
    'g1eppv5l': {
      'en': 'Next Tip',
      'hi': '',
      'mr': '',
    },
  },
  // GovernmentScheme_1
  {
    '09m85dov': {
      'en': 'Pradhan Mantri Matru Vandana Yojana (PMMVY)',
      'hi': '',
      'mr': '',
    },
    'rxk3o35a': {
      'en':
          'Financial assistance for pregnant and lactating mothers for better health and nutrition outcomes.',
      'hi': '',
      'mr': '',
    },
    '7jjhssq7': {
      'en': 'Eligibility Criteria',
      'hi': '',
      'mr': '',
    },
    'dmw2xyyx': {
      'en': 'Mother aged 19 years or above at the time of conception',
      'hi': '',
      'mr': '',
    },
    'temxba21': {
      'en': 'First live birth only',
      'hi': '',
      'mr': '',
    },
    'itc2pd5y': {
      'en': 'Registered at Anganwadi Center or approved health facility',
      'hi': '',
      'mr': '',
    },
    '08vhg70b': {
      'en': 'Family income below prescribed limit',
      'hi': '',
      'mr': '',
    },
    'yhpua09m': {
      'en': 'Application Steps',
      'hi': '',
      'mr': '',
    },
    'x33gxbhc': {
      'en': '1',
      'hi': '',
      'mr': '',
    },
    'pzlgyrke': {
      'en': 'Fill Form 1A at local Anganwadi Center',
      'hi': '',
      'mr': '',
    },
    'z7zgvxxi': {
      'en': 'Complete registration within first trimester',
      'hi': '',
      'mr': '',
    },
    'bop6pbx6': {
      'en': '2',
      'hi': '',
      'mr': '',
    },
    'td5o4n3n': {
      'en': 'Attach required documents',
      'hi': '',
      'mr': '',
    },
    'n3tjbehg': {
      'en': 'ID proof, bank details, and medical certificates',
      'hi': '',
      'mr': '',
    },
    '8h7j2wm1': {
      'en': '3',
      'hi': '',
      'mr': '',
    },
    '78uzhmmr': {
      'en': 'Submit to Supervisor for verification',
      'hi': '',
      'mr': '',
    },
    'gx5el8ue': {
      'en': 'Receive acknowledgment receipt',
      'hi': '',
      'mr': '',
    },
    'ouzfkte5': {
      'en': 'Documents Required',
      'hi': '',
      'mr': '',
    },
    '9ea7vkb1': {
      'en': 'Aadhaar Card (Mother & Husband)',
      'hi': '',
      'mr': '',
    },
    'z3dktkvj': {
      'en': 'Bank Account Details (Passbook)',
      'hi': '',
      'mr': '',
    },
    'jf8tka90': {
      'en': 'MCP Card (Mother & Child Protection)',
      'hi': '',
      'mr': '',
    },
    'vg88f8gs': {
      'en': 'Income Certificate',
      'hi': '',
      'mr': '',
    },
    'vk8hxye5': {
      'en': 'Need Help?',
      'hi': '',
      'mr': '',
    },
    'rmzj5p3n': {
      'en': 'Toll-Free Helpline: 1800-11-0000',
      'hi': '',
      'mr': '',
    },
    'iygbbatx': {
      'en': 'Visit: https://pmmvy.gov.in',
      'hi': '',
      'mr': '',
    },
    'edakekwu': {
      'en': 'Available Monday to Friday, 9 AM - 6 PM',
      'hi': '',
      'mr': '',
    },
    'p9lnojvz': {
      'en': 'Save to Favorites',
      'hi': '',
      'mr': '',
    },
    'btwxp87x': {
      'en': 'Apply Now',
      'hi': '',
      'mr': '',
    },
    'o7c1penq': {
      'en': 'PM Matru Vandana Yojana',
      'hi': '',
      'mr': '',
    },
    'mt1amrui': {
      'en': 'Updated: October 2024',
      'hi': '',
      'mr': '',
    },
  },
  // HealthTips_2
  {
    '59pwcf38': {
      'en': 'Balanced Nutrition During Pregnancy',
      'hi': '',
      'mr': '',
    },
    '856sbs49': {
      'en': 'Updated: Sep 15, 2025',
      'hi': '',
      'mr': '',
    },
    'jm7fdo02': {
      'en':
          'Eating a well-rounded diet is crucial for both mother and baby during pregnancy. Nutrients support healthy fetal growth and maternal wellbeing.',
      'hi': '',
      'mr': '',
    },
    'c2igtgsp': {
      'en': 'Why It\'s Important',
      'hi': '',
      'mr': '',
    },
    'lfhxil32': {
      'en':
          'Proper nutrition reduces risks of anemia, low birth weight, and fatigue.',
      'hi': '',
      'mr': '',
    },
    '2w63s7ym': {
      'en':
          'According to pediatricians, babies should sleep on their back for every sleep time - naps and at night - until they are 1 year old.',
      'hi': '',
      'mr': '',
    },
    '3ppkm4q0': {
      'en': 'A safe crib setup with firm mattress and fitted sheet',
      'hi': '',
      'mr': '',
    },
    'jr9rams4': {
      'en': 'How to Practice Safe Sleep',
      'hi': '',
      'mr': '',
    },
    '9ob1aoxj': {
      'en':
          'Eat a variety of vegetables, fruits, whole grains, and lean protein daily.',
      'hi': '',
      'mr': '',
    },
    '1f4jxsfx': {
      'en':
          'Include iron-rich foods (spinach, lentils) and calcium sources (milk, yogurt).',
      'hi': '',
      'mr': '',
    },
    'muevwj0m': {
      'en': 'Stay hydrated — aim for 8–10 glasses of water.',
      'hi': '',
      'mr': '',
    },
    'xx17wjtf': {
      'en': 'Room-share without bed-sharing for the first 6 months',
      'hi': '',
      'mr': '',
    },
    'imk7rpfn': {
      'en': 'What to Avoid',
      'hi': '',
      'mr': '',
    },
    'rogdnid5': {
      'en': 'Limit processed foods, excessive sugar, and high-mercury fish.',
      'hi': '',
      'mr': '',
    },
    'djxs66si': {
      'en': 'Key Takeaway',
      'hi': '',
      'mr': '',
    },
    'dfdz73n2': {
      'en': 'Eat a colorful plate every day',
      'hi': '',
      'mr': '',
    },
    'hiz0jyfh': {
      'en': 'Stay hydrated and take supplements if prescribed',
      'hi': '',
      'mr': '',
    },
    'reay8e0q': {
      'en': 'Avoid harmful foods',
      'hi': '',
      'mr': '',
    },
    'sf0ousrc': {
      'en': 'Previous Tip',
      'hi': '',
      'mr': '',
    },
    '4xljn0sj': {
      'en': 'Tip 2 of 3',
      'hi': '',
      'mr': '',
    },
    'd8bbkb8s': {
      'en': 'Next Tip',
      'hi': '',
      'mr': '',
    },
  },
  // HealthTips_3
  {
    '14xlzajl': {
      'en': 'Managing Stress During Pregnancy',
      'hi': '',
      'mr': '',
    },
    '3hb3yqb0': {
      'en': 'Updated: Sep 15, 2025',
      'hi': '',
      'mr': '',
    },
    'thngi6eh': {
      'en':
          'Stress is natural, but prolonged stress can affect both mother and baby. Mindful techniques improve emotional and physical health.',
      'hi': '',
      'mr': '',
    },
    'y18800jd': {
      'en': 'Why It\'s Important',
      'hi': '',
      'mr': '',
    },
    'e5s4x30i': {
      'en':
          'Reduces pregnancy complications, promotes better sleep, and supports baby’s brain development.',
      'hi': '',
      'mr': '',
    },
    'xjn9ng4s': {
      'en':
          'A calm mother nurtures a calm baby — mental health is part of prenatal care. \n                                                    – Psychologist',
      'hi': '',
      'mr': '',
    },
    '0id3xvqt': {
      'en': 'A safe crib setup with firm mattress and fitted sheet',
      'hi': '',
      'mr': '',
    },
    'btdibuki': {
      'en': 'How to Practice Safe Sleep',
      'hi': '',
      'mr': '',
    },
    'hrcq6j52': {
      'en': 'Practice deep breathing or prenatal yoga daily.',
      'hi': '',
      'mr': '',
    },
    'l8c8qskb': {
      'en': 'Talk to a trusted friend, family member, or counselor.',
      'hi': '',
      'mr': '',
    },
    'dblopbjw': {
      'en': 'Stay hydrated — aim for 8–10 glasses of water.',
      'hi': '',
      'mr': '',
    },
    'hspl57b0': {
      'en': 'Spend time on hobbies or gentle walks.',
      'hi': '',
      'mr': '',
    },
    'yqni3j7l': {
      'en': 'What to Avoid',
      'hi': '',
      'mr': '',
    },
    'm3lt0kda': {
      'en': 'Overworking, skipping rest, or isolating yourself emotionally.',
      'hi': '',
      'mr': '',
    },
    '9y2ywhcg': {
      'en': 'Key Takeaway',
      'hi': '',
      'mr': '',
    },
    '4dr2hce3': {
      'en': 'Incorporate 10–15 mins of relaxation daily',
      'hi': '',
      'mr': '',
    },
    'jjgjn6it': {
      'en': 'Talk about your feelings',
      'hi': '',
      'mr': '',
    },
    'zv8d87sh': {
      'en': 'Avoid high-stress environments',
      'hi': '',
      'mr': '',
    },
    'rahva71g': {
      'en': 'Previous Tip',
      'hi': '',
      'mr': '',
    },
    'b24ewgbu': {
      'en': 'Tip 3 of 3',
      'hi': '',
      'mr': '',
    },
    '1r6x5c1e': {
      'en': 'Next Tip',
      'hi': '',
      'mr': '',
    },
  },
  // GovernmentScheme_2
  {
    'z6aa1x6m': {
      'en': 'Lek Ladki Yojana',
      'hi': '',
      'mr': '',
    },
    'wd035gv6': {
      'en':
          'Financial assistance for pregnant and lactating mothers for better health and nutrition outcomes.',
      'hi': '',
      'mr': '',
    },
    'yb9yh9sx': {
      'en': 'Eligibility Criteria',
      'hi': '',
      'mr': '',
    },
    'zspg0ms1': {
      'en': 'All pregnant women delivering in public health facilities.',
      'hi': '',
      'mr': '',
    },
    '93ve0bdr': {
      'en':
          'Priority given to child below poverty line (BPL) and SC/ST categories.',
      'hi': '',
      'mr': '',
    },
    'd169cbd3': {
      'en': 'Family income below prescribed limit',
      'hi': '',
      'mr': '',
    },
    'sqwm546x': {
      'en': 'Application Steps',
      'hi': '',
      'mr': '',
    },
    'hkk2uhsb': {
      'en': '1',
      'hi': '',
      'mr': '',
    },
    'g66hvl7r': {
      'en': 'Fill Form 1A at local Anganwadi Center',
      'hi': '',
      'mr': '',
    },
    '6tk9ep5r': {
      'en': 'Complete registration within first trimester',
      'hi': '',
      'mr': '',
    },
    'n47vuqpv': {
      'en': '2',
      'hi': '',
      'mr': '',
    },
    'gr8ruqym': {
      'en': 'Present Aadhar card, BPL certificate ',
      'hi': '',
      'mr': '',
    },
    'o5plxwlt': {
      'en': 'ID proof, bank details, and medical certificates',
      'hi': '',
      'mr': '',
    },
    'vnlopkjp': {
      'en': '3',
      'hi': '',
      'mr': '',
    },
    'teufy7c0': {
      'en': 'Submit to Supervisor for verification',
      'hi': '',
      'mr': '',
    },
    'zil7zpyt': {
      'en': 'Receive acknowledgment receipt',
      'hi': '',
      'mr': '',
    },
    '22brw205': {
      'en': 'Documents Required',
      'hi': '',
      'mr': '',
    },
    '1f34446s': {
      'en': 'Aadhaar Card (Mother & Husband)',
      'hi': '',
      'mr': '',
    },
    'jij9x0of': {
      'en': 'Bank Account Details (Passbook)',
      'hi': '',
      'mr': '',
    },
    '3m5lxfji': {
      'en': 'MCP Card (Mother & Child Protection)',
      'hi': '',
      'mr': '',
    },
    '0sjmsymd': {
      'en': 'Income Certificate',
      'hi': '',
      'mr': '',
    },
    's3aojmou': {
      'en': 'Need Help?',
      'hi': '',
      'mr': '',
    },
    'rlnvzhyd': {
      'en': 'Toll-Free Helpline: 1800-11-0000',
      'hi': '',
      'mr': '',
    },
    'd7wlmqjz': {
      'en': 'Visit: https://mahacarekit.gov.in',
      'hi': '',
      'mr': '',
    },
    'p6hta0p0': {
      'en': 'Available Monday to Friday, 9 AM - 6 PM',
      'hi': '',
      'mr': '',
    },
    'n2a5k4gy': {
      'en': 'Save to Favorites',
      'hi': '',
      'mr': '',
    },
    '2zv6hp6j': {
      'en': 'Apply Now',
      'hi': '',
      'mr': '',
    },
    '0gvbe7e0': {
      'en': 'Lek Ladki Yojana',
      'hi': '',
      'mr': '',
    },
    '1tkvrdop': {
      'en': 'Updated: Oct 7, 2025',
      'hi': '',
      'mr': '',
    },
  },
  // GovernmentScheme_3
  {
    '1y2tyjtv': {
      'en': 'Janani Suraksha Yojana (JSY)',
      'hi': '',
      'mr': '',
    },
    's587bfbs': {
      'en':
          'This scheme provides financial incentives to families with one or two girl children, promoting education and preventing child marriages.',
      'hi': '',
      'mr': '',
    },
    'g11tjaa2': {
      'en': 'Eligibility Criteria',
      'hi': '',
      'mr': '',
    },
    'tllkdtwe': {
      'en':
          'Pregnant women from Below Poverty Line (BPL), Scheduled Castes (SC), and Scheduled Tribes (ST) families.',
      'hi': '',
      'mr': '',
    },
    'qtekucjj': {
      'en':
          'Women delivering in government or approved private health facilities.',
      'hi': '',
      'mr': '',
    },
    'jwb85pvg': {
      'en': 'Application Steps',
      'hi': '',
      'mr': '',
    },
    's6kg68j6': {
      'en': '1',
      'hi': '',
      'mr': '',
    },
    'b0e261rt': {
      'en': 'Fill Form 1A at local Anganwadi Center',
      'hi': '',
      'mr': '',
    },
    'bwia778w': {
      'en': 'Complete registration within first trimester',
      'hi': '',
      'mr': '',
    },
    'wpa7ocyp': {
      'en': '2',
      'hi': '',
      'mr': '',
    },
    'qmtuajc1': {
      'en': 'Present Aadhar card, BPL certificate ',
      'hi': '',
      'mr': '',
    },
    'u6gjh4za': {
      'en': 'ID proof, bank details, and medical certificates',
      'hi': '',
      'mr': '',
    },
    'yfagxqho': {
      'en': '3',
      'hi': '',
      'mr': '',
    },
    'kq016vu3': {
      'en': 'Submit to Supervisor for verification',
      'hi': '',
      'mr': '',
    },
    'xrdzb7or': {
      'en': 'Receive acknowledgment receipt',
      'hi': '',
      'mr': '',
    },
    'k2q1mo68': {
      'en': 'Documents Required',
      'hi': '',
      'mr': '',
    },
    '0g69cg4r': {
      'en': 'Aadhaar Card (Mother & Husband)',
      'hi': '',
      'mr': '',
    },
    'iwe2d7po': {
      'en': 'Bank Account Details (Passbook)',
      'hi': '',
      'mr': '',
    },
    '025k2u18': {
      'en': 'MCP Card (Mother & Child Protection)',
      'hi': '',
      'mr': '',
    },
    'hguzxo95': {
      'en': 'Income Certificate',
      'hi': '',
      'mr': '',
    },
    'nta2l59m': {
      'en': 'Need Help?',
      'hi': '',
      'mr': '',
    },
    'wd4x2f0a': {
      'en': 'Toll-Free Helpline: 1800-11-0000',
      'hi': '',
      'mr': '',
    },
    'zhdyt50c': {
      'en': 'Visit: https://mahacarekit.gov.in',
      'hi': '',
      'mr': '',
    },
    'm6wbcjds': {
      'en': 'Available Monday to Friday, 9 AM - 6 PM',
      'hi': '',
      'mr': '',
    },
    'sg35lfph': {
      'en': 'Save to Favorites',
      'hi': '',
      'mr': '',
    },
    'n0h29dg9': {
      'en': 'Apply Now',
      'hi': '',
      'mr': '',
    },
    'lsf51wkv': {
      'en': 'Janani Suraksha Yojana (JSY)',
      'hi': '',
      'mr': '',
    },
    'awth8031': {
      'en': 'Updated: Oct 7, 2025',
      'hi': '',
      'mr': '',
    },
  },
  // HealthTips_Main
  {
    'ejey8z0l': {
      'en': 'All',
      'hi': '',
      'mr': '',
    },
    'rx8wbnuy': {
      'en': 'Food Nutrition',
      'hi': '',
      'mr': '',
    },
    '160kgiih': {
      'en': 'Sleep',
      'hi': '',
      'mr': '',
    },
    'lo6tfkot': {
      'en': 'Home',
      'hi': '',
      'mr': '',
    },
    'gq6cqmjn': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    'tl984x84': {
      'en': 'Tips',
      'hi': '',
      'mr': '',
    },
    'g2b25cjb': {
      'en': 'Schemes',
      'hi': '',
      'mr': '',
    },
    '6rh8n3mz': {
      'en': 'Setting',
      'hi': '',
      'mr': '',
    },
    'ez5pl04f': {
      'en': 'Health Tips',
      'hi': '',
      'mr': '',
    },
  },
  // Reminder_Main
  {
    'gbsbkvu1': {
      'en': 'Upcoming Reminders',
      'hi': '',
      'mr': '',
    },
    'fc1f90hb': {
      'en': '💉',
      'hi': '',
      'mr': '',
    },
    'apehpepw': {
      'en': 'MMR Vaccination',
      'hi': '',
      'mr': '',
    },
    'c3n1ubua': {
      'en': 'Tomorrow, 10:00 AM',
      'hi': '',
      'mr': '',
    },
    'ukmyylwb': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    '0cm5ooe3': {
      'en': '💊',
      'hi': '',
      'mr': '',
    },
    'hbfkqa2i': {
      'en': 'Vitamin D Drops',
      'hi': '',
      'mr': '',
    },
    '5yi6yu29': {
      'en': 'Daily, 8:00 PM',
      'hi': '',
      'mr': '',
    },
    'fxtjwxm2': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    'rexm3ja6': {
      'en': '🩺',
      'hi': '',
      'mr': '',
    },
    'oojzqehj': {
      'en': '6-Month Checkup',
      'hi': '',
      'mr': '',
    },
    '87d4nfv0': {
      'en': 'March 15, 2:30 PM',
      'hi': '',
      'mr': '',
    },
    'ctjhw4w0': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    '7bpzz5nl': {
      'en': 'Completed',
      'hi': '',
      'mr': '',
    },
    'hzn3bh4x': {
      'en': '💉',
      'hi': '',
      'mr': '',
    },
    'xdhnz8at': {
      'en': 'Hepatitis B Vaccine',
      'hi': '',
      'mr': '',
    },
    'owtf4j5t': {
      'en': 'February 28, 11:00 AM',
      'hi': '',
      'mr': '',
    },
    'xahd40py': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    'lxs0mjjf': {
      'en': '🩺',
      'hi': '',
      'mr': '',
    },
    'o3184yad': {
      'en': '4-Month Wellness Visit',
      'hi': '',
      'mr': '',
    },
    's07fni1q': {
      'en': 'January 20, 3:00 PM',
      'hi': '',
      'mr': '',
    },
    'zieavt7h': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    '5d195uch': {
      'en': '💊',
      'hi': '',
      'mr': '',
    },
    'j0p57p1v': {
      'en': 'Iron Supplement',
      'hi': '',
      'mr': '',
    },
    '8uk97z4l': {
      'en': 'Daily for 30 days',
      'hi': '',
      'mr': '',
    },
    'tbb99fib': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    'aph1lzmq': {
      'en': 'Home',
      'hi': '',
      'mr': '',
    },
    'uhe5wii4': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    'rcncjhgj': {
      'en': 'Tips',
      'hi': '',
      'mr': '',
    },
    'fbla2v6s': {
      'en': 'Schemes',
      'hi': '',
      'mr': '',
    },
    'b1hhu3by': {
      'en': 'Setting',
      'hi': '',
      'mr': '',
    },
    'sdpb3mz2': {
      'en': 'Reminder',
      'hi': 'पृष्ठ शीर्षक',
      'mr': 'पृष्ठ शीर्षक',
    },
  },
  // REMINDER
  {
    'qad5kbjv': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    '3umck4o4': {
      'en': 'Upcoming Reminders',
      'hi': '',
      'mr': '',
    },
    'fq858fb0': {
      'en': '💉',
      'hi': '',
      'mr': '',
    },
    'z66avlun': {
      'en': 'MMR Vaccination',
      'hi': '',
      'mr': '',
    },
    'o0p3b74h': {
      'en': 'Tomorrow, 10:00 AM',
      'hi': '',
      'mr': '',
    },
    '80ssws66': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    'iiaxd2mz': {
      'en': '💊',
      'hi': '',
      'mr': '',
    },
    'q5hnn29x': {
      'en': 'Vitamin D Drops',
      'hi': '',
      'mr': '',
    },
    'gbpeu0vg': {
      'en': 'Daily, 8:00 PM',
      'hi': '',
      'mr': '',
    },
    '1zzgx579': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    'mqiq33na': {
      'en': '🩺',
      'hi': '',
      'mr': '',
    },
    'ay8vzn6e': {
      'en': '6-Month Checkup',
      'hi': '',
      'mr': '',
    },
    'geoanpd5': {
      'en': 'March 15, 2:30 PM',
      'hi': '',
      'mr': '',
    },
    'w5hyunfq': {
      'en': 'Pending',
      'hi': '',
      'mr': '',
    },
    '8j889vxv': {
      'en': 'Completed',
      'hi': '',
      'mr': '',
    },
    'vctlk5w1': {
      'en': '💉',
      'hi': '',
      'mr': '',
    },
    'pr6prxv7': {
      'en': 'Hepatitis B Vaccine',
      'hi': '',
      'mr': '',
    },
    'puh3hwee': {
      'en': 'February 28, 11:00 AM',
      'hi': '',
      'mr': '',
    },
    'aoe6tmwr': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    'p5ap2ef9': {
      'en': '🩺',
      'hi': '',
      'mr': '',
    },
    'lr3c4rus': {
      'en': '4-Month Wellness Visit',
      'hi': '',
      'mr': '',
    },
    'gpzvhmcp': {
      'en': 'January 20, 3:00 PM',
      'hi': '',
      'mr': '',
    },
    '1dnx5q5b': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    'b62fl66e': {
      'en': '💊',
      'hi': '',
      'mr': '',
    },
    '9tf4x1po': {
      'en': 'Iron Supplement',
      'hi': '',
      'mr': '',
    },
    'abrxzv3v': {
      'en': 'Daily for 30 days',
      'hi': '',
      'mr': '',
    },
    'klbplqdc': {
      'en': 'Done',
      'hi': '',
      'mr': '',
    },
    '75ok8dyq': {
      'en': 'Add Reminder',
      'hi': '',
      'mr': '',
    },
  },
  // TIPS
  {
    '9nz94gya': {
      'en': 'Health Tips',
      'hi': '',
      'mr': '',
    },
    'dt5aelue': {
      'en': 'All',
      'hi': '',
      'mr': '',
    },
    'yextg7yf': {
      'en': 'Feeding',
      'hi': '',
      'mr': '',
    },
    'eytfmenh': {
      'en': 'Sleep',
      'hi': '',
      'mr': '',
    },
    '7n44yaz2': {
      'en': 'Safety',
      'hi': '',
      'mr': '',
    },
    'mdngivmk': {
      'en': 'Growth',
      'hi': '',
      'mr': '',
    },
    'pmbj404f': {
      'en': 'Essential Breastfeeding Tips for New Mothers',
      'hi': '',
      'mr': '',
    },
    'qeem2igp': {
      'en':
          'Learn the fundamentals of successful breastfeeding, from proper positioning to establishing a feeding routine that works for you and your baby.',
      'hi': '',
      'mr': '',
    },
    'lyhtwhor': {
      'en': '5 min read',
      'hi': '',
      'mr': '',
    },
    'uiuxv23n': {
      'en': 'Read More',
      'hi': '',
      'mr': '',
    },
    'vgqwigta': {
      'en': 'Creating Healthy Sleep Patterns for Your Baby',
      'hi': '',
      'mr': '',
    },
    'kfj8k0je': {
      'en':
          'Discover gentle techniques to help your little one develop consistent sleep habits while ensuring they get the rest they need for healthy growth.',
      'hi': '',
      'mr': '',
    },
    '7f5c0con': {
      'en': '7 min read',
      'hi': '',
      'mr': '',
    },
    'gee1t2q8': {
      'en': 'Read More',
      'hi': '',
      'mr': '',
    },
    '6kduwlxl': {
      'en': 'Baby-Proofing Your Home: A Complete Guide',
      'hi': '',
      'mr': '',
    },
    'lt8phig9': {
      'en':
          'Essential safety measures every parent should know to create a secure environment as your baby begins to explore and move around.',
      'hi': '',
      'mr': '',
    },
    '5lrjfkhf': {
      'en': '10 min read',
      'hi': '',
      'mr': '',
    },
    '340janvp': {
      'en': 'Read More',
      'hi': '',
      'mr': '',
    },
    'tiq73g05': {
      'en': 'Understanding Your Baby\'s Growth Milestones',
      'hi': '',
      'mr': '',
    },
    'lod5dxr0': {
      'en':
          'Track your baby\'s development with confidence. Learn what to expect at each stage and when to celebrate those precious first moments.',
      'hi': '',
      'mr': '',
    },
    '8qhuvkin': {
      'en': '8 min read',
      'hi': '',
      'mr': '',
    },
    'tapcpkdn': {
      'en': 'Read More',
      'hi': '',
      'mr': '',
    },
    '8inuwvf2': {
      'en': 'Self-Care for New Mothers: You Matter Too',
      'hi': '',
      'mr': '',
    },
    'kesnkrxo': {
      'en':
          'Remember to take care of yourself while caring for your baby. Simple strategies to maintain your physical and emotional well-being.',
      'hi': '',
      'mr': '',
    },
    'zzpmr01e': {
      'en': '6 min read',
      'hi': '',
      'mr': '',
    },
    'fxo7bv9q': {
      'en': 'Read More',
      'hi': '',
      'mr': '',
    },
    'dii6bjxy': {
      'en': 'Saved Tips',
      'hi': '',
      'mr': '',
    },
  },
  // Add_NewReminder
  {
    'sst4ysvz': {
      'en': 'Hi, Aarav!',
      'hi': 'नमस्ते, अर्जुन!',
      'mr': 'नमस्कार, अर्जुन!',
    },
    'vl0if9qa': {
      'en': 'Your Newborn Care Companion',
      'hi': 'आपका नवजात शिशु देखभाल साथी',
      'mr': 'तुमचा नवजात बाळाच्या काळजीचा साथीदार',
    },
    '1kp8awjz': {
      'en': 'Vaccination',
      'hi': 'टीकाकरण',
      'mr': 'लसीकरण',
    },
    'zfb3f9g1': {
      'en': 'Health Checkup',
      'hi': 'स्वास्थ्य जांच',
      'mr': 'आरोग्य तपासणी',
    },
    'wj7kaphq': {
      'en': 'Select Baby',
      'hi': 'बेबी का चयन करें',
      'mr': 'बाळ निवडा',
    },
    '4amea1zl': {
      'en': 'Aarav',
      'hi': 'अर्जुन',
      'mr': 'अर्जुन',
    },
    'cjez8k4n': {
      'en': '4 months old',
      'hi': '4 महीने का',
      'mr': '४ महिन्यांचा',
    },
    '80elvzvf': {
      'en': '+ Add Baby',
      'hi': '+ बेबी जोड़ें',
      'mr': '+ बाळ जोडा',
    },
    'ijwc0iw7': {
      'en': 'Reminder Details',
      'hi': 'अनुस्मारक विवरण',
      'mr': 'रिमाइंडर तपशील',
    },
    'd51uolw3': {
      'en': 'Title',
      'hi': 'शीर्षक',
      'mr': 'शीर्षक',
    },
    '1p3nekx8': {
      'en': 'Enter Title',
      'hi': 'शीर्षक दर्ज करें',
      'mr': 'शीर्षक प्रविष्ट करा',
    },
    'mmff04hm': {
      'en': 'Sep 15, 2025',
      'hi': '15 सितंबर, 2025',
      'mr': '१५ सप्टेंबर, २०२५',
    },
    'wbe4ngah': {
      'en': '10:00 AM',
      'hi': '10:00 AM',
      'mr': 'सकाळी १०:०० वा.',
    },
    'uhx958mg': {
      'en': 'Clinics Hospital',
      'hi': 'क्लीनिक अस्पताल',
      'mr': 'क्लिनिक्स हॉस्पिटल',
    },
    'kopeydee': {
      'en': 'Notes',
      'hi': 'नोट्स',
      'mr': 'नोट्स',
    },
    '2doo2qhf': {
      'en': 'Add any additional notes',
      'hi': 'कोई अतिरिक्त नोट जोड़ें',
      'mr': 'कोणत्याही अतिरिक्त नोट्स जोडा',
    },
    '25rguv4p': {
      'en': 'Cancel',
      'hi': 'रद्द करना',
      'mr': 'रद्द करा',
    },
    'o6hp0t3b': {
      'en': 'Save',
      'hi': 'बचाना',
      'mr': 'जतन करा',
    },
    'hrkg3azf': {
      'en': 'Home',
      'hi': '',
      'mr': '',
    },
    'u6uzd3xu': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    '48uq0ug2': {
      'en': 'Tips',
      'hi': '',
      'mr': '',
    },
    'j6j68fmg': {
      'en': 'Schemes',
      'hi': '',
      'mr': '',
    },
    'j6sr8qk5': {
      'en': 'Setting',
      'hi': '',
      'mr': '',
    },
    'dzyy413u': {
      'en': 'Reminder',
      'hi': 'पृष्ठ शीर्षक',
      'mr': 'पृष्ठ शीर्षक',
    },
  },
  // GovSchemes_Main
  {
    'b7s3nchq': {
      'en': 'Completed',
      'hi': '',
      'mr': '',
    },
    'fphat3cy': {
      'en': 'All',
      'hi': 'सभी',
      'mr': 'सर्व',
    },
    '3asfsfku': {
      'en': 'Pregnancy',
      'hi': 'गर्भावस्था',
      'mr': 'गर्भधारणा',
    },
    'w4d11lj8': {
      'en': 'Girl Child',
      'hi': 'बालिका',
      'mr': 'मुलगी',
    },
    '9olw8eap': {
      'en': 'Child',
      'hi': 'बच्चा',
      'mr': 'मूल',
    },
    'kgcy544k': {
      'en': 'Pradhan Mantri Matru Vandana Yojana (PMMVY)',
      'hi': 'राष्ट्रीय बाल स्वास्थ्य कार्यक्रम (आरबीएसके)',
      'mr': 'राष्ट्रीय बाल स्वास्थ्य कार्यक्रम (RBSK)',
    },
    'yn8ovclt': {
      'en': 'Mother',
      'hi': 'बच्चा',
      'mr': 'मूल',
    },
    'jwddnpie': {
      'en': 'Free specialized health care for BPL users',
      'hi': 'बीपीएल बच्चों के लिए निःशुल्क विशेष स्वास्थ्य देखभाल',
      'mr': 'बीपीएल मुलांसाठी मोफत विशेष आरोग्य सेवा',
    },
    'h1ow58w4': {
      'en': 'Available nationwide',
      'hi': 'देश भर में उपलब्ध',
      'mr': 'देशभरात उपलब्ध',
    },
    'dxltqnfd': {
      'en': 'Details',
      'hi': 'विवरण',
      'mr': 'तपशील',
    },
    '1qu4ustm': {
      'en': 'Check Eligibility',
      'hi': 'पात्रता की जाँच करें',
      'mr': 'पात्रता तपासा',
    },
    '82tedweg': {
      'en': 'Lek Ladki Yojana',
      'hi': 'एकीकृत बाल विकास सेवाएँ',
      'mr': 'एकात्मिक बाल विकास सेवा',
    },
    'mux6e5pd': {
      'en': 'Girl Child',
      'hi': 'बच्चा',
      'mr': 'मूल',
    },
    'iw7upynj': {
      'en': 'Nutrition and health services for children',
      'hi': 'बच्चों के लिए पोषण और स्वास्थ्य सेवाएँ',
      'mr': 'मुलांसाठी पोषण आणि आरोग्य सेवा',
    },
    '5jsldv0t': {
      'en': 'Available nationwide',
      'hi': 'देश भर में उपलब्ध',
      'mr': 'देशभरात उपलब्ध',
    },
    '62z6vx6p': {
      'en': 'Details',
      'hi': 'विवरण',
      'mr': 'तपशील',
    },
    'xbjpnu86': {
      'en': 'Locate Center',
      'hi': 'केंद्र का पता लगाएँ',
      'mr': 'केंद्र शोधा',
    },
    'fscze12d': {
      'en': 'Janani Suraksha Yojana',
      'hi': 'जननी सुरक्षा योजना',
      'mr': 'जननी सुरक्षा योजना',
    },
    '9et23l49': {
      'en': 'Pregnancy',
      'hi': 'गर्भावस्था',
      'mr': 'गर्भधारणा',
    },
    'ys1bvpkk': {
      'en': 'Safe delivery and post-delivery care',
      'hi': 'सुरक्षित प्रसव और प्रसवोत्तर देखभाल',
      'mr': 'सुरक्षित प्रसूती आणि प्रसूतीनंतरची काळजी',
    },
    'g5dg72xv': {
      'en': 'Available nationwide',
      'hi': 'देश भर में उपलब्ध',
      'mr': 'देशभरात उपलब्ध',
    },
    'fi43dvha': {
      'en': 'Details',
      'hi': 'विवरण',
      'mr': 'तपशील',
    },
    '2q1nz57s': {
      'en': 'Check Eligibility',
      'hi': 'पात्रता की जाँच करें',
      'mr': 'पात्रता तपासा',
    },
    'x04solhr': {
      'en': 'Home',
      'hi': '',
      'mr': '',
    },
    '9vkkk1xi': {
      'en': 'Reminders',
      'hi': '',
      'mr': '',
    },
    '2oj458ua': {
      'en': 'Tips',
      'hi': '',
      'mr': '',
    },
    'or9g85cb': {
      'en': 'Schemes',
      'hi': '',
      'mr': '',
    },
    'bktiui06': {
      'en': 'Setting',
      'hi': '',
      'mr': '',
    },
    'sum37iz4': {
      'en': 'Government Schemes',
      'hi': 'पृष्ठ शीर्षक',
      'mr': 'पृष्ठ शीर्षक',
    },
  },
  // Dashboard
  {
    '9c2bqt06': {
      'en': 'Good Morning, Kaveri',
      'hi': 'सुप्रभात, कावेरी',
      'mr': 'शुभ सकाळ, कावेरी',
    },
    'nowr5unn': {
      'en': 'Today • Aug 16 4 months old',
      'hi': 'आज • 16 अगस्त 4 महीने का',
      'mr': 'आज • १६ ऑगस्ट ४ महिन्यांचा',
    },
    'atxdvcdj': {
      'en': '7-day streak!',
      'hi': '7 दिन का सिलसिला!',
      'mr': '७ दिवसांचा सिलसिला!',
    },
    '1820ngth': {
      'en': 'Next Vaccine',
      'hi': 'अगला टीका',
      'mr': 'पुढील लस',
    },
    '6kf7uv6k': {
      'en': '12524',
      'hi': '12524',
      'mr': '१२५२४',
    },
    's08nb3mo': {
      'en': 'Days',
      'hi': 'दिन',
      'mr': 'दिवस',
    },
    'hplchmwa': {
      'en': 'Jan',
      'hi': 'जनवरी',
      'mr': 'जानेवारी',
    },
    '2gpo9i44': {
      'en': 'July 2027',
      'hi': 'जुलाई 2027',
      'mr': 'जुलै २०२७',
    },
    '4tsan0ac': {
      'en': 'City Airprt',
      'hi': 'शहर हवाई अड्डा',
      'mr': 'शहर विमानतळ',
    },
    '09f97r34': {
      'en': 'Next Scan',
      'hi': 'अगला स्कैन',
      'mr': 'पुढील स्कॅन',
    },
    'tcxuyki3': {
      'en': '12022',
      'hi': '12022',
      'mr': '१२०२२',
    },
    '3xizywf5': {
      'en': 'Months',
      'hi': 'महीने',
      'mr': 'महिने',
    },
    'btnu36kw': {
      'en': 'July',
      'hi': 'जुलाई',
      'mr': 'जुलै',
    },
    '939mg34w': {
      'en': 'July 2027',
      'hi': 'जुलाई 2027',
      'mr': 'जुलै २०२७',
    },
    'bn6idhup': {
      'en': 'City Airprt',
      'hi': 'शहर हवाई अड्डा',
      'mr': 'शहर विमानतळ',
    },
    'wzrg9j76': {
      'en': 'Quick Access',
      'hi': 'त्वरित पहुँच',
      'mr': 'जलद प्रवेश',
    },
    'qr7yiqh6': {
      'en': 'Add Reminder',
      'hi': 'अनुस्मारक जोड़ें',
      'mr': 'स्मरणपत्र जोडा',
    },
    'zvkb8d02': {
      'en': 'Health Tips',
      'hi': 'स्वास्थ्य सुझाव',
      'mr': 'आरोग्य टिप्स',
    },
    '0krofbzv': {
      'en': 'Government Schemes',
      'hi': 'सरकारी योजनाएँ',
      'mr': 'सरकारी योजना',
    },
    '2lflua3f': {
      'en': 'Achievement banner',
      'hi': 'उपलब्धि बैनर',
      'mr': 'अचिव्हमेंट बॅनर',
    },
    'lmlh41qz': {
      'en': 'Health Tip card',
      'hi': 'स्वास्थ्य टिप कार्ड',
      'mr': 'आरोग्य टिप कार्ड',
    },
    'dejnkhcw': {
      'en': 'Government',
      'hi': 'सरकार',
      'mr': 'सरकार',
    },
    'sx7o4qj8': {
      'en': 'Schemes',
      'hi': 'योजनाओं',
      'mr': 'योजना',
    },
    'k9rcm3fs': {
      'en': 'Scheme Spotlight card',
      'hi': 'योजना स्पॉटलाइट कार्ड',
      'mr': 'स्कीम स्पॉटलाइट कार्ड',
    },
    'ofyrl54b': {
      'en': 'What Saved helped you',
      'hi': 'क्या बचाया गया आपकी मदद की',
      'mr': 'सेव्ह्डने तुम्हाला काय मदत केली?',
    },
    'iopqs3og': {
      'en': 'within for and programm',
      'hi': 'के लिए और कार्यक्रम के भीतर',
      'mr': 'फॉर अँड प्रोग्राममध्ये',
    },
    '6olguz3z': {
      'en': 'announcement',
      'hi': 'घोषणा',
      'mr': 'घोषणा',
    },
    '2yx0b28l': {
      'en': 'Recent Activity list',
      'hi': 'हाल की गतिविधि सूची',
      'mr': 'अलीकडील क्रियाकलाप यादी',
    },
    '1vp0xvy8': {
      'en': 'Account',
      'hi': 'खाता',
      'mr': 'खाते',
    },
    'q9tljc2t': {
      'en': 'Government',
      'hi': 'सरकार',
      'mr': 'सरकार',
    },
    '1p69a8mx': {
      'en': 'Recent Activity',
      'hi': 'हाल की गतिविधि',
      'mr': 'अलीकडील क्रियाकलाप',
    },
    'cmy0tlju': {
      'en': 'Care Sufficient',
      'hi': 'पर्याप्त देखभाल',
      'mr': 'पुरेशी काळजी',
    },
  },
  // HomepageComponent
  {
    'kau5cqks': {
      'en': 'NeoNurture',
      'hi': 'नियोन्यूट्रे',
      'mr': 'निओनर्चर',
    },
    '519edbpk': {
      'en': 'Upcoming Reminders',
      'hi': 'आगामी अनुस्मारक',
      'mr': 'आगामी स्मरणपत्रे',
    },
    'sbtesbzb': {
      'en': 'Don\'t miss a single shot for your little one.',
      'hi': 'अपने छोटे बच्चे के लिए एक भी मौका न चूकें।',
      'mr': 'तुमच्या लहान बाळासाठी एकही क्षण चुकवू नका.',
    },
    'i5l639wp': {
      'en': 'BCG Vaccine',
      'hi': 'बीसीजी वैक्सीन',
      'mr': 'बीसीजी लस',
    },
    'jtppfsvs': {
      'en': 'Oct 24, 2024',
      'hi': '24 अक्टूबर, 2024',
      'mr': '२४ ऑक्टोबर, २०२४',
    },
    'kg2xmuuz': {
      'en': 'Overdue',
      'hi': 'अतिदेय',
      'mr': 'मुदत संपली',
    },
    'u1qbmvna': {
      'en': 'Polio Drop',
      'hi': 'पोलियो ड्रॉप',
      'mr': 'पोलिओ ड्रॉप',
    },
    'i6wmdfgi': {
      'en': 'Nov 05, 2024',
      'hi': '5 नवंबर, 2024',
      'mr': '५ नोव्हेंबर २०२४',
    },
    'du6oq471': {
      'en': 'Due Soon',
      'hi': 'जल्द ही देय',
      'mr': 'लवकरच देय',
    },
    '7k55n90b': {
      'en': 'Hepatitis B',
      'hi': 'हेपेटाइटिस बी',
      'mr': 'हिपॅटायटीस बी',
    },
    'r87g7kg7': {
      'en': 'Dec 15, 2024',
      'hi': '15 दिसंबर, 2024',
      'mr': '१५ डिसेंबर २०२४',
    },
    '20c8vkic': {
      'en': 'Upcoming',
      'hi': 'आगामी',
      'mr': 'आगामी',
    },
    'upuh4j39': {
      'en': 'View All',
      'hi': 'सभी को देखें',
      'mr': 'सर्व पहा',
    },
    '1f4s0f3v': {
      'en': 'Mark All as Done',
      'hi': 'सभी को पूर्ण के रूप में चिह्नित करें',
      'mr': 'सर्व पूर्ण झाले म्हणून चिन्हांकित करा',
    },
    'atw7a10g': {
      'en': 'Your Profile',
      'hi': 'आपकी प्रोफ़ाइल',
      'mr': 'तुमचे प्रोफाइल',
    },
    'uurlbwe4': {
      'en': 'Aarav Sharma',
      'hi': 'आरव शर्मा',
      'mr': 'आरव शर्मा',
    },
    '3iuokdx6': {
      'en': 'Parent',
      'hi': 'माता-पिता',
      'mr': 'पालक',
    },
    'ypaqyz54': {
      'en': 'Add Family Member',
      'hi': 'परिवार के सदस्य जोड़ें',
      'mr': 'कुटुंबातील सदस्य जोडा',
    },
    '3hmjkzhy': {
      'en': 'Government Health Schemes',
      'hi': 'सरकारी स्वास्थ्य योजनाएँ',
      'mr': 'सरकारी आरोग्य योजना',
    },
    'zkzjhdpl': {
      'en': 'Mother & Child Health Initiative',
      'hi': 'मातृ एवं शिशु स्वास्थ्य पहल',
      'mr': 'आई आणि बाल आरोग्य उपक्रम',
    },
    'hwru6h8j': {
      'en':
          'Explore government-backed programs designed to support the health and well-being of mothers and children.',
      'hi':
          'माताओं और बच्चों के स्वास्थ्य और कल्याण के लिए बनाए गए सरकार समर्थित कार्यक्रमों का अन्वेषण करें।',
      'mr':
          'माता आणि मुलांच्या आरोग्य आणि कल्याणासाठी तयार केलेल्या सरकार-समर्थित कार्यक्रमांचा शोध घ्या.',
    },
    'rebmkrf4': {
      'en': 'Apply Now',
      'hi': 'अभी अप्लाई करें',
      'mr': 'आत्ताच अर्ज करा',
    },
    'ppi3ieyy': {
      'en': 'Know More',
      'hi': 'अधिक जानते हैं',
      'mr': 'अधिक जाणून घ्या',
    },
  },
  // ReminderComp
  {
    'pzxn1gg5': {
      'en': 'Add New Reminder',
      'hi': 'नया अनुस्मारक जोड़ें',
      'mr': 'नवीन रिमाइंडर जोडा',
    },
    'whfgxxkq': {
      'en': 'Hi, Kaveri!',
      'hi': 'नमस्ते कावेरी!',
      'mr': 'हाय, कावेरी!',
    },
    'awdzz7ek': {
      'en': 'Your Newborn Care Companion',
      'hi': 'आपका नवजात शिशु देखभाल साथी',
      'mr': 'तुमचा नवजात बाळाच्या काळजीचा साथीदार',
    },
    '40r9z13v': {
      'en': 'Vaccination',
      'hi': 'टीकाकरण',
      'mr': 'लसीकरण',
    },
    'dxpl3ix8': {
      'en': 'Health Checkup',
      'hi': 'स्वास्थ्य जांच',
      'mr': 'आरोग्य तपासणी',
    },
    '898alki8': {
      'en': 'Scan',
      'hi': 'स्कैन',
      'mr': 'स्कॅन करा',
    },
    'zw0qc4o3': {
      'en': 'Select Baby',
      'hi': 'बेबी का चयन करें',
      'mr': 'बाळ निवडा',
    },
    'hx69wm11': {
      'en': 'Arjun',
      'hi': 'अर्जुन',
      'mr': 'अर्जुन',
    },
    'ey4cm6wz': {
      'en': '4 months old',
      'hi': '4 महीने का',
      'mr': '४ महिन्यांचा',
    },
    '58pafz6r': {
      'en': '+ Add Baby',
      'hi': '+ बेबी जोड़ें',
      'mr': '+ बाळ जोडा',
    },
    'u01q7ryg': {
      'en': 'Reminder Details',
      'hi': 'अनुस्मारक विवरण',
      'mr': 'रिमाइंडर तपशील',
    },
    'yxonx3hq': {
      'en': 'Title',
      'hi': 'शीर्षक',
      'mr': 'शीर्षक',
    },
    '3x2yypsn': {
      'en': 'Enter Title',
      'hi': 'शीर्षक दर्ज करें',
      'mr': 'शीर्षक प्रविष्ट करा',
    },
    'bar83cvy': {
      'en': 'Sep 15, 2024',
      'hi': '15 सितंबर, 2024',
      'mr': '१५ सप्टेंबर, २०२४',
    },
    'pyzwiq22': {
      'en': '10:00 AM',
      'hi': '10:00 AM',
      'mr': 'सकाळी १०:०० वा.',
    },
    'j2pdxvi4': {
      'en': 'Clinics Hospital',
      'hi': 'क्लीनिक अस्पताल',
      'mr': 'क्लिनिक्स हॉस्पिटल',
    },
    'qi9ojaze': {
      'en': 'Notes',
      'hi': 'नोट्स',
      'mr': 'नोट्स',
    },
    'lyll59vy': {
      'en': 'Add any additional notes',
      'hi': 'कोई अतिरिक्त नोट जोड़ें',
      'mr': 'कोणत्याही अतिरिक्त नोट्स जोडा',
    },
    'tgie70r1': {
      'en': 'Cancel',
      'hi': 'रद्द करना',
      'mr': 'रद्द करा',
    },
    'k5gtlx40': {
      'en': 'Save',
      'hi': 'बचाना',
      'mr': 'जतन करा',
    },
  },
  // Miscellaneous
  {
    '2mcq41ow': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '7jkycyze': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '4spawol8': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'w2oxpzvl': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '6kva5403': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '6omtoh0d': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'oka3ry0a': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'h55gn080': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'inb4fk5k': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '3omc22p9': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '6i3xcwd6': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'gyfb6eks': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'e3i38ig7': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '8jgsenry': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '88u2zs3c': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '4kb6lvih': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '7is3p259': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    '227ogs5i': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'sn621wg4': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'ok5m3xk2': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'vl3kqikb': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'yodqd5mh': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'v6w5xbic': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'wpc88ln8': {
      'en': '',
      'hi': '',
      'mr': '',
    },
    'x80fzhmr': {
      'en': '',
      'hi': '',
      'mr': '',
    },
  },
].reduce((a, b) => a..addAll(b));
