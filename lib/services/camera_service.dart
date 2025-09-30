import 'dart:io';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class CameraService {
  static CameraController? _controller;
  static List<CameraDescription> _cameras = [];
  static bool _isInitialized = false;

  static CameraController? get controller => _controller;
  static List<CameraDescription> get cameras => _cameras;
  static bool get isInitialized => _isInitialized;

  static Future<bool> initialize() async {
    try {
      // Kamera izni kontrol et
      final status = await Permission.camera.request();
      if (status != PermissionStatus.granted) {
        if (kDebugMode) {
          print('Kamera izni verilmedi');
        }
        return false;
      }

      // Kameraları al
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (kDebugMode) {
          print('Kamera bulunamadı');
        }
        return false;
      }

      // Ön kamera varsa onu kullan, yoksa ilk kamerayı kullan
      CameraDescription selectedCamera = _cameras.first;
      for (var camera in _cameras) {
        if (camera.lensDirection == CameraLensDirection.front) {
          selectedCamera = camera;
          break;
        }
      }

      // Kamera kontrolcüsünü başlat
      _controller = CameraController(
        selectedCamera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.bgra8888,
      );

      await _controller!.initialize();
      _isInitialized = true;

      if (kDebugMode) {
        print('Kamera başarıyla başlatıldı: ${selectedCamera.name}');
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Kamera başlatma hatası: $e');
      }
      return false;
    }
  }

  static Future<void> dispose() async {
    if (_controller != null) {
      await _controller!.dispose();
      _controller = null;
      _isInitialized = false;
    }
  }

  static Future<void> switchCamera() async {
    if (_cameras.length < 2) return;
    
    try {
      await _controller?.dispose();
      
      // Mevcut kameranın tersini seç
      final currentLensDirection = _controller?.description.lensDirection;
      CameraDescription newCamera = _cameras.first;
      
      for (var camera in _cameras) {
        if (camera.lensDirection != currentLensDirection) {
          newCamera = camera;
          break;
        }
      }
      
      _controller = CameraController(
        newCamera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.bgra8888,
      );
      
      await _controller!.initialize();
    } catch (e) {
      if (kDebugMode) {
        print('Kamera değiştirme hatası: $e');
      }
    }
  }

  static Future<XFile?> takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return null;
    }

    try {
      return await _controller!.takePicture();
    } catch (e) {
      if (kDebugMode) {
        print('Fotoğraf çekme hatası: $e');
      }
      return null;
    }
  }

  static Future<void> startVideoRecording() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return;
    }

    try {
      await _controller!.startVideoRecording();
    } catch (e) {
      if (kDebugMode) {
        print('Video kayıt başlatma hatası: $e');
      }
    }
  }

  static Future<XFile?> stopVideoRecording() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return null;
    }

    try {
      return await _controller!.stopVideoRecording();
    } catch (e) {
      if (kDebugMode) {
        print('Video kayıt durdurma hatası: $e');
      }
      return null;
    }
  }

  static bool get isRecording => _controller?.value.isRecordingVideo ?? false;
}



