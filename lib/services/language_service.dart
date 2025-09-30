import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  
  Locale _currentLocale = const Locale('en', 'US');
  
  Locale get currentLocale => _currentLocale;
  bool get isEnglish => _currentLocale.languageCode == 'en';
  bool get isTurkish => _currentLocale.languageCode == 'tr';
  
  // İngilizce metinler
  static const Map<String, String> _englishTexts = {
    'welcome': 'Welcome',
    'user': 'User',
    'profile': 'Profile',
    'history': 'History',
    'start_new_test': 'Start New Test',
    'settings': 'Settings',
    'logout': 'Logout',
    'language': 'Language',
    'english': 'English',
    'turkish': 'Turkish',
    'select_language': 'Select Language',
    'phalen_test_1': '1st Phalen Test',
    'phalen_test_2': '2nd Phalen Test',
    'prepare_hands': 'Prepare your hands as shown',
    'countdown': 'Countdown',
    'select_numbness_area': 'Select Numbness Area',
    'select_tingling_area': 'Select Tingling Area',
    'select_pain_area': 'Select Pain Area',
    'movement_instruction': 'Movement Instruction',
    'movement_will_be_done': 'The movement will be done for 5 seconds',
    'index_movement': 'Index Movement',
    'middle_movement': 'Middle Movement',
    'ring_movement': 'Ring Movement',
    'pinky_movement': 'Pinky Movement',
    'preparation': 'Preparation',
    'seconds': 'seconds',
    'analyzing': 'Analyzing...',
    'prediction': 'Prediction',
    'disease_data': 'Disease Data',
    'left_hand': 'Left Hand',
    'right_hand': 'Right Hand',
    'ready': 'Ready',
    'start': 'Start',
    'next': 'Next',
    'previous': 'Previous',
    'finish': 'Finish',
    'cancel': 'Cancel',
    'continue': 'Continue',
    'selected_areas': 'Selected Areas',
  };
  
  // Türkçe metinler
  static const Map<String, String> _turkishTexts = {
    'welcome': 'Hoş Geldiniz',
    'user': 'Kullanıcı',
    'profile': 'Profil',
    'history': 'Geçmiş',
    'start_new_test': 'Yeni Test Başlat',
    'settings': 'Ayarlar',
    'logout': 'Çıkış Yap',
    'language': 'Dil',
    'english': 'İngilizce',
    'turkish': 'Türkçe',
    'select_language': 'Dil Seçin',
    'phalen_test_1': '1. Phalen Testi',
    'phalen_test_2': '2. Phalen Testi',
    'prepare_hands': 'Ellerinizi gösterildiği şekilde hazırlayın',
    'countdown': 'Geri Sayım',
    'select_numbness_area': 'Uyuşma Bölgesi Seçiniz',
    'select_tingling_area': 'Karıncalanma Bölgesi Seçiniz',
    'select_pain_area': 'Ağrı Bölgesi Seçiniz',
    'movement_instruction': 'Hareket İzahı',
    'movement_will_be_done': 'Hareket 5 saniye boyunca yapılacak',
    'index_movement': 'İşaret Hareketi',
    'middle_movement': 'Orta Hareketi',
    'ring_movement': 'Yüzük Hareketi',
    'pinky_movement': 'Serçe Hareketi',
    'preparation': 'Hazırlık',
    'seconds': 'saniye',
    'analyzing': 'Analiz Ediliyor...',
    'prediction': 'Tahmin Ediliyor',
    'disease_data': 'Hastalık Verileri',
    'left_hand': 'Sol El',
    'right_hand': 'Sağ El',
    'ready': 'Hazır',
    'start': 'Başla',
    'next': 'İleri',
    'previous': 'Geri',
    'finish': 'Bitir',
    'cancel': 'İptal',
    'continue': 'Devam',
    'selected_areas': 'Seçilen Bölgeler',
  };
  
  String getText(String key) {
    if (isTurkish) {
      return _turkishTexts[key] ?? _englishTexts[key] ?? key;
    }
    return _englishTexts[key] ?? key;
  }
  
  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'en';
    _currentLocale = Locale(languageCode);
    notifyListeners();
  }
  
  Future<void> setLanguage(String languageCode) async {
    _currentLocale = Locale(languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
    notifyListeners();
  }
  
  Future<void> toggleLanguage() async {
    if (isEnglish) {
      await setLanguage('tr');
    } else {
      await setLanguage('en');
    }
  }
}
