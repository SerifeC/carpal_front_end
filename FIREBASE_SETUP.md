# Firebase Kurulum Rehberi

## ✅ Tamamlanan Adımlar

### 1. Firebase Konfigürasyon Dosyaları
- ✅ `google-services.json` - Android için Firebase konfigürasyonu
- ✅ `firebase_options.dart` - Flutter için Firebase seçenekleri
- ✅ Firebase proje bilgileri güncellendi

### 2. Android Konfigürasyonu
- ✅ `build.gradle` dosyaları güncellendi
- ✅ Google Services plugin eklendi
- ✅ Package name güncellendi: `com.celikbas.applicationcarpallast`

### 3. Flutter Konfigürasyonu
- ✅ Firebase bağımlılıkları eklendi
- ✅ Main.dart Firebase ile entegre edildi

## 🚀 Çalıştırma Adımları

### 1. Flutter SDK Kurulumu
```bash
# Flutter SDK'yı indirin ve PATH'e ekleyin
# https://flutter.dev/docs/get-started/install
```

### 2. Proje Dizininde
```bash
cd C:\Users\serife\AndroidStudioProjects\cts_app_flutter
```

### 3. Bağımlılıkları Yükleyin
```bash
flutter pub get
```

### 4. Android Emülatör Başlatın
- Android Studio'da AVD Manager'dan emülatör başlatın

### 5. Uygulamayı Çalıştırın
```bash
flutter run
```

## 🔥 Firebase Proje Bilgileri

- **Proje ID**: `applicationcarpallast`
- **Package Name**: `com.celikbas.applicationcarpallast`
- **API Key**: `AIzaSyA-ufnvwy4KXUf7eboU3WrY3kzznyfRa8M`
- **App ID**: `1:230447916914:android:444f62641b4306e186dfeb`

## 📱 Özellikler

- ✅ Kullanıcı girişi ve kaydı (Firebase Auth)
- ✅ Test sonuçlarını kaydetme (Firestore)
- ✅ Modern UI tasarımı
- ✅ Gradient arka plan
- ✅ Yuvarlak butonlar
- ✅ Responsive tasarım

## 🛠️ Geliştirme

### Yeni Ekran Ekleme
1. `lib/screens/` klasöründe yeni dosya oluşturun
2. `main.dart` dosyasında route ekleyin
3. Gerekli navigasyon linklerini güncelleyin

### Firebase Veritabanı
- **Collection**: `test_results`
- **Document**: `{userId}`
- **Subcollection**: `results`

## 📞 Destek

Herhangi bir sorun yaşarsanız:
1. Flutter doctor komutunu çalıştırın
2. Android Studio'da projeyi açın
3. Gradle sync yapın
4. Clean ve rebuild yapın
