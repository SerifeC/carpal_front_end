import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:camera/camera.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../services/firebase_service.dart';
import '../services/auth_service.dart';

class IndexRecordScreen extends StatefulWidget {
  const IndexRecordScreen({super.key});

  @override
  State<IndexRecordScreen> createState() => _IndexRecordScreenState();
}

class _IndexRecordScreenState extends State<IndexRecordScreen> {
  int _countdown = 5;
  bool _isTestActive = false;
  Timer? _timer;
  
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _startTest();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        CameraDescription? frontCamera;
        for (var camera in _cameras!) {
          if (camera.lensDirection == CameraLensDirection.front) {
            frontCamera = camera;
            break;
          }
        }
        
        _cameraController = CameraController(
          frontCamera ?? _cameras![0],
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

  void _switchCamera() async {
    if (_cameras == null || _cameras!.length <= 1) return;
    
    final currentIndex = _cameras!.indexOf(_cameraController!.description);
    final nextIndex = (currentIndex + 1) % _cameras!.length;
    
    await _cameraController!.dispose();
    
    _cameraController = CameraController(
      _cameras![nextIndex],
      ResolutionPreset.high,
      enableAudio: false,
    );
    
    await _cameraController!.initialize();
    setState(() {});
  }

  void _startTest() {
    setState(() {
      _isTestActive = true;
    });
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      print('Index Record - Timer çalışıyor, countdown: $_countdown');
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
        print('Index Record - Kalan süre: $_countdown');
      } else {
        _timer?.cancel();
        print('Index Record - Süre bitti, test tamamlanıyor...');
        _finishTest();
      }
    });
  }

  void _finishTest() async {
    print('Index Record - _finishTest çağrıldı');
    
    if (!mounted) {
      print('Index Record - Widget mounted değil, çıkılıyor');
      return;
    }
    
    print('Index Record - Widget mounted, sayfa geçişi yapılıyor');
    
    // Test bitti, middle prep sayfasına git (ÖNCELİK)
    print('Index Record - /mid-prep sayfasına geçiş yapılıyor...');
    context.go('/mid-prep');
    print('Index Record - context.go başarılı');
    
    // Test durumunu güncelle (ARKA PLAN)
    if (mounted) {
      setState(() {
        _isTestActive = false;
      });
    }
    
    // Firebase'e test sonuçlarını kaydet (ARKA PLAN)
    _saveTestResults();
  }

  Future<void> _saveTestResults() async {
    try {
      final firebaseService = Provider.of<FirebaseService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      
      final uid = authService.currentUser?.uid;
      if (uid != null) {
        final testData = {
          'test_type': 'index_movement',
          'duration': 5,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        };
        
        await firebaseService.saveMediaPipeResults(uid, testData);
        print('Index Record - Test sonuçları Firebase\'e kaydedildi');
      }
    } catch (e) {
      print('Index Record - Test sonuçları kaydetme hatası: $e');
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
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => context.go('/main-menu'),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'İşaret Parmağı Testi Kayıt',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                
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
                    'assets/images/index.png',
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                const SizedBox(height: 40),
                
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
                const SizedBox(height: 30),
                
                Text(
                  _isTestActive ? 'Test devam ediyor...' : 'Test tamamlandı!',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
