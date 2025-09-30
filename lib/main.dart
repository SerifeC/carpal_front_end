import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'router/app_router.dart';
import 'services/auth_service.dart';
import 'services/firebase_service.dart';
import 'services/camera_service.dart';
import 'services/video_service.dart';
import 'services/ai_model_service.dart';
import 'services/model_runner.dart';
import 'services/language_service.dart';
import 'services/test_session_service.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    
    // Firebase'i başlat
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      print('Firebase başarıyla başlatıldı');
    } catch (e) {
      print('Firebase başlatma hatası: $e');
      // Firebase hatası olsa bile uygulama açılsın
    }
    
    // AI modelini yükle (hata durumunda uygulama yine de açılsın)
    try {
      await AIModelService.loadModel();
      print('AI model başarıyla yüklendi');
      // Model dosyası mevcut değil, şimdilik atla
      // await ModelRunner.loadModel('assets/model/model.tflite');
    } catch (e) {
      print('AI model yükleme hatası (uygulama devam ediyor): $e');
    }
    
    // Dil servisini başlat
    try {
      final languageService = LanguageService();
      await languageService.loadLanguage();
      print('Dil servisi başarıyla yüklendi');
    } catch (e) {
      print('Dil servisi yükleme hatası: $e');
    }
    
    runApp(const CTSApp());
  } catch (e) {
    print('Uygulama başlatma hatası: $e');
    // Hata durumunda basit bir uygulama göster
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Uygulama başlatılamadı: $e'),
        ),
      ),
    ));
  }
}

class CTSApp extends StatelessWidget {
  const CTSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => LanguageService()),
        ChangeNotifierProvider(create: (_) => TestSessionService()),
        ChangeNotifierProvider(create: (_) => FirebaseService()),
      ],
      child: MaterialApp.router(
        title: 'CTS App - Karpal Tünel Sendromu Teşhisi',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
        ),
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}