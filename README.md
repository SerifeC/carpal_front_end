# CTS App Flutter

Karpal Tünel Sendromu Uzaktan Teşhis Uygulaması - Flutter Versiyonu

## 📱 Özellikler

- **Phalen Testi**: Karpal tünel sendromu için standart test
- **Hareket Analizi**: El hareketlerinin kamera ile analizi
- **Test Geçmişi**: Geçmiş test sonuçlarını görüntüleme
- **Firebase Entegrasyonu**: Verilerin bulutta saklanması
- **Modern UI**: Gradient tasarım ve kullanıcı dostu arayüz

## 🚀 Kurulum

### Gereksinimler
- Flutter SDK (3.0.0+)
- Android Studio / VS Code
- Firebase projesi

### Adımlar

1. **Projeyi klonlayın**
   ```bash
   git clone <repository-url>
   cd cts_app_flutter
   ```

2. **Bağımlılıkları yükleyin**
   ```bash
   flutter pub get
   ```

3. **Firebase konfigürasyonu**
   - Firebase Console'da yeni proje oluşturun
   - Android uygulaması ekleyin
   - `google-services.json` dosyasını `android/app/` klasörüne koyun
   - `firebase_options.dart` dosyasındaki API anahtarlarını güncelleyin

4. **Uygulamayı çalıştırın**
   ```bash
   flutter run
   ```

## 📁 Proje Yapısı

```
lib/
├── main.dart                 # Ana uygulama dosyası
├── screens/                  # Ekranlar
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── main_menu_screen.dart
│   ├── profile_screen.dart
│   ├── phalen_test_screen.dart
│   ├── motion_prep_screen.dart
│   ├── motion_record_screen.dart
│   ├── results_screen.dart
│   ├── history_screen.dart
│   ├── settings_screen.dart
│   └── about_screen.dart
├── widgets/                  # Özel widget'lar
│   ├── gradient_background.dart
│   └── rounded_button.dart
└── services/                 # Servisler
    ├── auth_service.dart
    └── firebase_service.dart
```

## 🎨 Tasarım

- **Gradient Arka Plan**: Mavi tonlarında gradient tasarım
- **Yuvarlak Butonlar**: Modern ve kullanıcı dostu butonlar
- **Kart Tasarımı**: Bilgilerin düzenli gösterimi
- **Responsive**: Farklı ekran boyutlarına uyumlu

## 🔧 Geliştirme

### Yeni Ekran Ekleme
1. `lib/screens/` klasöründe yeni dosya oluşturun
2. `main.dart` dosyasında route ekleyin
3. Gerekli navigasyon linklerini güncelleyin

### Yeni Widget Ekleme
1. `lib/widgets/` klasöründe yeni dosya oluşturun
2. Gerekli yerlerde import edin

## 📱 Ekranlar

- **Splash Screen**: Uygulama açılış ekranı
- **Login/Register**: Kullanıcı girişi ve kaydı
- **Main Menu**: Ana menü ve test seçenekleri
- **Phalen Test**: Karpal tünel sendromu testi
- **Hareket Testi**: El hareket analizi
- **Sonuçlar**: Test sonuçlarını görüntüleme
- **Geçmiş**: Test geçmişi
- **Profil**: Kullanıcı profili
- **Ayarlar**: Uygulama ayarları
- **Hakkında**: Uygulama bilgileri

## 🔥 Firebase

- **Authentication**: Kullanıcı girişi ve kaydı
- **Firestore**: Test sonuçlarını saklama
- **Storage**: Medya dosyalarını saklama

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır.

## 👥 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/AmazingFeature`)
3. Commit yapın (`git commit -m 'Add some AmazingFeature'`)
4. Push yapın (`git push origin feature/AmazingFeature`)
5. Pull Request oluşturun


