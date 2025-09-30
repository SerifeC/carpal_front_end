import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:camera/camera.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/language_service.dart';
import '../services/test_session_service.dart';
import '../services/firebase_service.dart';
import '../services/auth_service.dart';
import '../services/ai_model_service.dart';

class PhalenTest1Screen extends StatefulWidget {
  const PhalenTest1Screen({super.key});

  @override
  State<PhalenTest1Screen> createState() => _PhalenTest1ScreenState();
}

class _PhalenTest1ScreenState extends State<PhalenTest1Screen> {
  int _countdown = 3; //3 saniye (test için)
  Timer? _timer;
  bool _isTestActive = false;
  
  // Kamera
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;

  @override
  void initState() {
    super.initState();
    // Test oturumunu güncelle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final testSession = Provider.of<TestSessionService>(context, listen: false);
      testSession.updateTestStep('phalen_test_1');
    });
    _initializeCamera();
    _initializeMediaPipe();
    _startTest();
  }

  Future<void> _initializeMediaPipe() async {
    await AIModelService.initializeMediaPipe();
  }

  Future<void> _switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;
    
    try {
      await _cameraController?.dispose();
      
      // Mevcut kameranın tersini seç
      final currentLensDirection = _cameraController?.description.lensDirection;
      CameraDescription newCamera = _cameras!.first;
      
      for (var camera in _cameras!) {
        if (camera.lensDirection != currentLensDirection) {
          newCamera = camera;
          break;
        }
      }
      
      _cameraController = CameraController(
        newCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );
      
      await _cameraController!.initialize();
      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      print('Kamera değiştirme hatası: $e');
    }
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        // Ön kamerayı seç
        CameraDescription selectedCamera = _cameras!.first;
        for (var camera in _cameras!) {
          if (camera.lensDirection == CameraLensDirection.front) {
            selectedCamera = camera;
            break;
          }
        }
        
        _cameraController = CameraController(
          selectedCamera, // Ön kamera seçildi
          ResolutionPreset.high,
          enableAudio: false,
        );
        await _cameraController!.initialize();
        setState(() {
          _isCameraInitialized = true;
        });
      }
    } catch (e) {
      print('Kamera başlatma hatası: $e');
    }
  }

  void _startTest() {
    setState(() {
      _isTestActive = true;
    });
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      print('Phalen Test 1 - Timer çalışıyor, countdown: $_countdown');
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
        print('Phalen Test 1 - Kalan süre: $_countdown');
      } else {
        _timer?.cancel();
        print('Phalen Test 1 - Süre bitti, test tamamlanıyor...');
        _finishTest();
      }
    });
  }

  void _finishTest() async {
    print('Phalen Test 1 - _finishTest çağrıldı');
    
    if (!mounted) {
      print('Phalen Test 1 - Widget mounted değil, çıkılıyor');
      return;
    }
    
    print('Phalen Test 1 - Widget mounted, sayfa geçişi yapılıyor');
    
    // Test bitti, el bölge seçim sayfasına git
    try {
      context.go('/numbness-selection');
      print('Phalen Test 1 - context.go başarılı');
    } catch (e) {
      print('Phalen Test 1 - context.go hatası: $e');
    }
    
    // MediaPipe sonuçlarını kaydet (arka planda)
    _saveTestResults();
  }

  Future<void> _saveTestResults() async {
    try {
      final firebaseService = Provider.of<FirebaseService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      
      final uid = authService.currentUser?.uid;
      if (uid != null) {
        final testData = {
          'test_type': 'phalen_test_1',
          'duration': 60, // 60 saniye
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'camera_used': _cameraController?.description.lensDirection.toString(),
        };
        
        await firebaseService.savePhalenTest(uid, 'phalen_test_1', testData);
      }
    } catch (e) {
      print('Test sonuçları kaydetme hatası: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Scaffold(
          body: GradientBackground(
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                    // Test başlığı
                    Text(
                      languageService.getText('phalen_test_1'),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Kamera görüntüsü veya ana görsel
                    if (_isCameraInitialized && _cameraController != null)
                      Stack(
                        children: [
                          Container(
                            width: 250,
                            height: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CameraPreview(_cameraController!),
                            ),
                          ),
                          // Kamera çevirme butonu
                          if (_cameras != null && _cameras!.length > 1)
                            Positioned(
                              bottom: 10,
                              right: 10,
                              child: FloatingActionButton(
                                mini: true,
                                onPressed: _switchCamera,
                                backgroundColor: Colors.black54,
                                child: const Icon(Icons.switch_camera, color: Colors.white),
                              ),
                            ),
                        ],
                      )
                    else
                      Image.asset(
                        'assets/images/phalen.png',
                        width: 250,
                        height: 250,
                        fit: BoxFit.contain,
                      ),
                    const SizedBox(height: 40),
                    
                    // Geri sayım
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$_countdown',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Test durumu
                    Text(
                      _isTestActive 
                        ? languageService.getText('countdown')
                        : languageService.getText('ready'),
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white70,
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // İptal butonu
                    RoundedButton(
                      text: languageService.getText('cancel'),
                      onPressed: () {
                        _timer?.cancel();
                        context.go('/main-menu');
                      },
                      width: 200,
                      height: 50,
                      backgroundColor: Colors.red.withOpacity(0.8),
                      textColor: Colors.white,
                    ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
