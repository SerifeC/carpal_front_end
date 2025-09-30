import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:camera/camera.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../widgets/camera_widget.dart';
import '../services/language_service.dart';
import '../services/test_session_service.dart';
import '../services/ai_model_service.dart';

class MovementInstructionScreen extends StatefulWidget {
  const MovementInstructionScreen({super.key});

  @override
  State<MovementInstructionScreen> createState() => _MovementInstructionScreenState();
}

class _MovementInstructionScreenState extends State<MovementInstructionScreen> {
  int _currentMovement = 0;
  final List<String> _movements = ['index', 'middle', 'ring', 'pinky'];
  bool _isPreparing = true;
  int _prepCountdown = 3;
  int _movementCountdown = 5;
  Timer? _timer;
  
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
      testSession.updateTestStep('movement_instruction');
    });
    _initializeCamera();
    _startPreparation();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0], // Ön kamera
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

  void _startPreparation() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_prepCountdown > 0) {
        setState(() {
          _prepCountdown--;
        });
      } else {
        _timer?.cancel();
        _startMovement();
      }
    });
  }

  void _startMovement() {
    setState(() {
      _isPreparing = false;
    });
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_movementCountdown > 0) {
        setState(() {
          _movementCountdown--;
        });
      } else {
        _timer?.cancel();
        _nextMovement();
      }
    });
  }

  void _nextMovement() {
    if (_currentMovement < _movements.length - 1) {
      setState(() {
        _currentMovement++;
        _isPreparing = true;
        _prepCountdown = 3;
        _movementCountdown = 5;
      });
      _startPreparation();
    } else {
      // Tüm hareketler tamamlandı, sonuç sayfasına git
      context.go('/index-instruction');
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
                    // Progress bar
                    LinearProgressIndicator(
                      value: (_currentMovement + 1) / _movements.length,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    const SizedBox(height: 30),
                    
                    // Başlık
                    Text(
                      _isPreparing 
                        ? languageService.getText('preparation')
                        : languageService.getText(_getMovementKey()),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Açıklama
                    if (!_isPreparing)
                      Text(
                        languageService.getText('movement_will_be_done'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    const SizedBox(height: 40),
                    
                    // Ana görsel - Kamera
                    Container(
                      width: 300,
                      height: 225,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: CameraWidget(
                          width: 300,
                          height: 225,
                          showLandmarks: true, // MediaPipe landmark'larını göster
                          showSwitchButton: true,
                          onHandDetected: (landmarks) {
                            // AI model ile el tespiti
                            print('Movement Instruction - El tespit edildi: ${landmarks.length} landmark');
                            AIModelService.processHandLandmarks(landmarks);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Geri sayım
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                        border: Border.all(
                          color: Colors.white,
                          width: 4,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${_isPreparing ? _prepCountdown : _movementCountdown}',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Durum metni
                    Text(
                      _isPreparing 
                        ? '${languageService.getText('preparation')} ${languageService.getText('seconds')}'
                        : '${languageService.getText('movement_will_be_done')}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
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

  String _getMovementKey() {
    switch (_movements[_currentMovement]) {
      case 'index':
        return 'index_movement';
      case 'middle':
        return 'middle_movement';
      case 'ring':
        return 'ring_movement';
      case 'pinky':
        return 'pinky_movement';
      default:
        return 'movement_instruction';
    }
  }

  String _getMovementImage() {
    switch (_movements[_currentMovement]) {
      case 'index':
        return 'assets/images/index.png';
      case 'middle':
        return 'assets/images/mid.png';
      case 'ring':
        return 'assets/images/ring.png';
      case 'pinky':
        return 'assets/images/pinky.png';
      default:
        return 'assets/images/hand_position.png';
    }
  }
}
