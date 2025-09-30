import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:async';
import '../services/camera_service.dart';
import '../services/ai_model_service.dart';

class CameraWidget extends StatefulWidget {
  final Function(List<List<double>>)? onHandDetected;
  final bool showLandmarks;
  final double width;
  final double height;
  final bool showSwitchButton;

  const CameraWidget({
    super.key,
    this.onHandDetected,
    this.showLandmarks = true,
    this.width = 300,
    this.height = 225,
    this.showSwitchButton = true,
  });

  @override
  State<CameraWidget> createState() => _CameraWidgetState();
}

class _CameraWidgetState extends State<CameraWidget> {
  bool _isInitialized = false;
  bool _isInitializing = false;
  Timer? _handDetectionTimer;
  List<List<double>> _currentLandmarks = [];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _initializeMediaPipe();
  }

  Future<void> _initializeMediaPipe() async {
    await AIModelService.initializeMediaPipe();
  }

  Future<void> _initializeCamera() async {
    if (_isInitializing) return;
    
    setState(() {
      _isInitializing = true;
    });

    try {
      final success = await CameraService.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = success;
          _isInitializing = false;
        });
        
        if (success) {
          _startHandDetection();
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitialized = false;
          _isInitializing = false;
        });
      }
    }
  }

  void _startHandDetection() {
    if (CameraService.controller == null) return;
    
    // Her 200ms'de bir el tespiti yap
    _handDetectionTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) async {
      if (!mounted || CameraService.controller == null) {
        timer.cancel();
        return;
      }
      
      try {
        final image = await CameraService.controller!.takePicture();
        final imageBytes = await image.readAsBytes();
        
        // MediaPipe ile el tespiti
        final landmarks = await AIModelService.detectHandLandmarks(imageBytes);
        
        if (landmarks.isNotEmpty) {
          setState(() {
            _currentLandmarks = landmarks;
          });
          
          if (widget.onHandDetected != null) {
            widget.onHandDetected!(landmarks);
          }
        }
      } catch (e) {
        // Hata durumunda timer'ı iptal et
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _handDetectionTimer?.cancel();
    CameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isInitializing) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade400, width: 2),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 10),
              Text('Kamera başlatılıyor...'),
            ],
          ),
        ),
      );
    }

    if (!_isInitialized || CameraService.controller == null) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade400, width: 2),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.camera_alt,
                size: 50,
                color: Colors.grey.shade600,
              ),
              const SizedBox(height: 10),
              Text(
                'Kamera kullanılamıyor',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              ElevatedButton(
                onPressed: _initializeCamera,
                child: const Text('Tekrar Dene'),
              ),
            ],
          ),
        ),
      );
    }

    return Stack(
      children: [
        Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.blue.shade300, width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: CameraPreview(CameraService.controller!),
          ),
        ),
        // MediaPipe landmark'larını çiz
        if (widget.showLandmarks && _currentLandmarks.isNotEmpty)
          Positioned.fill(
            child: CustomPaint(
              painter: LandmarkPainter(_currentLandmarks),
            ),
          ),
        if (widget.showSwitchButton)
          Positioned(
            bottom: 10,
            right: 10,
            child: FloatingActionButton(
              mini: true,
              onPressed: CameraService.switchCamera,
              backgroundColor: Colors.black54,
              child: const Icon(Icons.switch_camera, color: Colors.white),
            ),
          ),
      ],
    );
  }
}

// MediaPipe landmark'larını çizen CustomPainter
class LandmarkPainter extends CustomPainter {
  final List<List<double>> landmarks;
  
  LandmarkPainter(this.landmarks);
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red
      ..strokeWidth = 3.0
      ..style = PaintingStyle.fill;
    
    final linePaint = Paint()
      ..color = Colors.green
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    
    // Landmark'ları çiz
    for (int i = 0; i < landmarks.length; i++) {
      final landmark = landmarks[i];
      final x = landmark[0] * size.width;
      final y = landmark[1] * size.height;
      
      // Nokta çiz
      canvas.drawCircle(Offset(x, y), 4.0, paint);
      
      // Nokta numarasını yaz
      final textPainter = TextPainter(
        text: TextSpan(
          text: '$i',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(x - 6, y - 6));
    }
    
    // El çizgilerini çiz (MediaPipe formatında)
    if (landmarks.length >= 21) {
      // Başparmak çizgileri
      _drawLine(canvas, linePaint, 0, 1, size); // WRIST -> THUMB_CMC
      _drawLine(canvas, linePaint, 1, 2, size); // THUMB_CMC -> THUMB_MCP
      _drawLine(canvas, linePaint, 2, 3, size); // THUMB_MCP -> THUMB_IP
      _drawLine(canvas, linePaint, 3, 4, size); // THUMB_IP -> THUMB_TIP
      
      // İşaret parmağı çizgileri
      _drawLine(canvas, linePaint, 0, 5, size); // WRIST -> INDEX_FINGER_MCP
      _drawLine(canvas, linePaint, 5, 6, size); // INDEX_FINGER_MCP -> INDEX_FINGER_PIP
      _drawLine(canvas, linePaint, 6, 7, size); // INDEX_FINGER_PIP -> INDEX_FINGER_DIP
      _drawLine(canvas, linePaint, 7, 8, size); // INDEX_FINGER_DIP -> INDEX_FINGER_TIP
      
      // Orta parmak çizgileri
      _drawLine(canvas, linePaint, 0, 9, size); // WRIST -> MIDDLE_FINGER_MCP
      _drawLine(canvas, linePaint, 9, 10, size); // MIDDLE_FINGER_MCP -> MIDDLE_FINGER_PIP
      _drawLine(canvas, linePaint, 10, 11, size); // MIDDLE_FINGER_PIP -> MIDDLE_FINGER_DIP
      _drawLine(canvas, linePaint, 11, 12, size); // MIDDLE_FINGER_DIP -> MIDDLE_FINGER_TIP
      
      // Yüzük parmağı çizgileri
      _drawLine(canvas, linePaint, 0, 13, size); // WRIST -> RING_FINGER_MCP
      _drawLine(canvas, linePaint, 13, 14, size); // RING_FINGER_MCP -> RING_FINGER_PIP
      _drawLine(canvas, linePaint, 14, 15, size); // RING_FINGER_PIP -> RING_FINGER_DIP
      _drawLine(canvas, linePaint, 15, 16, size); // RING_FINGER_DIP -> RING_FINGER_TIP
      
      // Serçe parmak çizgileri
      _drawLine(canvas, linePaint, 0, 17, size); // WRIST -> PINKY_MCP
      _drawLine(canvas, linePaint, 17, 18, size); // PINKY_MCP -> PINKY_PIP
      _drawLine(canvas, linePaint, 18, 19, size); // PINKY_PIP -> PINKY_DIP
      _drawLine(canvas, linePaint, 19, 20, size); // PINKY_DIP -> PINKY_TIP
    }
  }
  
  void _drawLine(Canvas canvas, Paint paint, int from, int to, Size size) {
    if (from < landmarks.length && to < landmarks.length) {
      final fromLandmark = landmarks[from];
      final toLandmark = landmarks[to];
      
      final fromX = fromLandmark[0] * size.width;
      final fromY = fromLandmark[1] * size.height;
      final toX = toLandmark[0] * size.width;
      final toY = toLandmark[1] * size.height;
      
      canvas.drawLine(
        Offset(fromX, fromY),
        Offset(toX, toY),
        paint,
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



