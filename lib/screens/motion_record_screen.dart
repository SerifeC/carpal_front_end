import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:camera/camera.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../widgets/camera_widget.dart';
import '../services/ai_model_service.dart';
import '../services/firebase_service.dart';
import '../services/auth_service.dart';
import 'package:provider/provider.dart';

class MotionRecordScreen extends StatefulWidget {
  const MotionRecordScreen({super.key});

  @override
  State<MotionRecordScreen> createState() => _MotionRecordScreenState();
}

class _MotionRecordScreenState extends State<MotionRecordScreen> {
  int _currentFinger = 0;
  final List<String> _fingers = [
    'Başparmak',
    'İşaret Parmağı',
    'Orta Parmak',
    'Yüzük Parmağı',
    'Serçe Parmağı',
  ];
  
  // Kamera
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  
  // Test durumu
  int _countdown = 5;
  bool _isRecording = false;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _startRecording();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0],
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

  void _startRecording() {
    setState(() {
      _isRecording = true;
    });
    _countDown();
  }

  void _countDown() {
    if (_countdown > 0) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _countdown--;
          });
          _countDown();
        }
      });
    } else {
      _completeTest();
    }
  }

  void _completeTest() async {
    setState(() {
      _isRecording = false;
      _isCompleted = true;
    });
    
    // Firebase'e test sonuçlarını kaydet
    await _saveTestResults();
    
    // 2 saniye sonra bir sonraki ekrana geç
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/results');
      }
    });
  }

  Future<void> _saveTestResults() async {
    try {
      final firebaseService = Provider.of<FirebaseService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      
      final uid = authService.currentUser?.uid;
      if (uid != null) {
        final testData = {
          'test_type': 'motion_movement',
          'duration': 5, // 5 saniye
          'timestamp': DateTime.now().millisecondsSinceEpoch,
          'fingers_tested': _fingers,
        };
        
        await firebaseService.saveMediaPipeResults(uid, testData);
        print('Motion Record - Test sonuçları Firebase\'e kaydedildi');
      }
    } catch (e) {
      print('Motion Record - Test sonuçları kaydetme hatası: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hareket Kaydı'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Kamera önizleme alanı
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: CameraWidget(
                      width: double.infinity,
                      height: double.infinity,
                      showLandmarks: true, // MediaPipe landmark'larını göster
                      showSwitchButton: true,
                      onHandDetected: (landmarks) {
                        // AI model ile el tespiti
                        print('Motion Record - El tespit edildi: ${landmarks.length} landmark');
                        AIModelService.processHandLandmarks(landmarks);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Test bilgileri
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _fingers[_currentFinger],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Parmağınızı kameraya doğru hareket ettirin',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 20),
                      if (_isRecording)
                        Column(
                          children: [
                            Text(
                              'Kalan Süre: $_countdown',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const CircularProgressIndicator(),
                          ],
                        )
                      else if (_isCompleted)
                        const Column(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 50,
                              color: Colors.green,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Test Tamamlandı!',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        )
                      else
                        RoundedButton(
                          text: 'Kaydı Başlat',
                          onPressed: () {
                            setState(() {
                              _isRecording = true;
                            });
                            _startRecording();
                          },
                          width: double.infinity,
                          height: 50,
                        ),
                    ],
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
