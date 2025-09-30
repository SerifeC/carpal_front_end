import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

class VideoUtils {
  static const String _baseFolder = 'videos';
  static const double _defaultFps = 30.0;

  /// Video dosya adı oluşturur
  static String generateVideoFilename(String testName, String userId) {
    final now = DateTime.now();
    final timestamp = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    
    final cleanTestName = testName.toLowerCase().replaceAll(' ', '_');
    return '${cleanTestName}_$timestamp.mp4';
  }

  /// Yerel video dosya yolu oluşturur
  static Future<String> getLocalVideoPath(String testName, String userId) async {
    final filename = generateVideoFilename(testName, userId);
    final directory = await getApplicationDocumentsDirectory();
    final videosDir = Directory('${directory.path}/$_baseFolder/$userId');
    
    if (!await videosDir.exists()) {
      await videosDir.create(recursive: true);
    }
    
    return '${videosDir.path}/$filename';
  }

  /// Firebase video yolu oluşturur
  static String getFirebaseVideoPath(String testName, String userId) {
    final filename = generateVideoFilename(testName, userId);
    return '$_baseFolder/$userId/$filename';
  }

  /// Video dosyasını Firebase Storage'a yükler
  static Future<String> uploadVideoToFirebase(String localPath, String testName, String userId) async {
    try {
      final firebasePath = getFirebaseVideoPath(testName, userId);
      final ref = FirebaseStorage.instance.ref().child(firebasePath);
      final uploadTask = ref.putFile(File(localPath));
      
      await uploadTask;
      final downloadUrl = await ref.getDownloadURL();
      
      if (kDebugMode) {
        print('Video Firebase\'e yüklendi: $downloadUrl');
      }
      
      return downloadUrl;
    } catch (e) {
      if (kDebugMode) {
        print('Video yükleme hatası: $e');
      }
      rethrow;
    }
  }

  /// Video metadata'sını Firestore'a kaydeder
  static Future<void> saveVideoMetadata(String userId, String testName, String videoUrl, Map<String, dynamic> metadata) async {
    try {
      await FirebaseFirestore.instance
          .collection('test_videos')
          .doc(userId)
          .collection('videos')
          .add({
        'testName': testName,
        'videoUrl': videoUrl,
        'timestamp': FieldValue.serverTimestamp(),
        'metadata': metadata,
        'userId': userId,
      });
      
      if (kDebugMode) {
        print('Video metadata kaydedildi');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Video metadata kaydetme hatası: $e');
      }
      rethrow;
    }
  }

  /// Kullanıcının video listesini getirir
  static Future<List<Map<String, dynamic>>> getUserVideos(String userId) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('test_videos')
          .doc(userId)
          .collection('videos')
          .orderBy('timestamp', descending: true)
          .get();
      
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          ...data,
        };
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Video listesi getirme hatası: $e');
      }
      return [];
    }
  }

  /// Video dosyasını siler
  static Future<bool> deleteVideo(String videoId, String userId) async {
    try {
      // Firestore'dan metadata'yı sil
      await FirebaseFirestore.instance
          .collection('test_videos')
          .doc(userId)
          .collection('videos')
          .doc(videoId)
          .delete();
      
      if (kDebugMode) {
        print('Video metadata silindi: $videoId');
      }
      
      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Video silme hatası: $e');
      }
      return false;
    }
  }

  /// Video dosyasının boyutunu hesaplar
  static Future<int> getVideoFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      if (kDebugMode) {
        print('Video dosya boyutu hesaplama hatası: $e');
      }
      return 0;
    }
  }

  /// Video dosyasının süresini hesaplar (basit hesaplama)
  static Duration estimateVideoDuration(int fileSizeBytes, double fps) {
    // Basit hesaplama - gerçek implementasyon için video metadata'sı okunmalı
    final estimatedFrames = fileSizeBytes / 10000; // Tahmini frame sayısı
    final durationSeconds = estimatedFrames / fps;
    return Duration(seconds: durationSeconds.round());
  }

  /// Video kalitesi ayarları
  static Map<String, dynamic> getVideoQualitySettings(String quality) {
    switch (quality.toLowerCase()) {
      case 'low':
        return {
          'width': 640,
          'height': 480,
          'fps': 15.0,
          'bitrate': 1000000, // 1 Mbps
        };
      case 'medium':
        return {
          'width': 1280,
          'height': 720,
          'fps': 30.0,
          'bitrate': 2500000, // 2.5 Mbps
        };
      case 'high':
        return {
          'width': 1920,
          'height': 1080,
          'fps': 30.0,
          'bitrate': 5000000, // 5 Mbps
        };
      default:
        return {
          'width': 1280,
          'height': 720,
          'fps': 30.0,
          'bitrate': 2500000,
        };
    }
  }

  /// Video sıkıştırma ayarları
  static Map<String, dynamic> getCompressionSettings() {
    return {
      'crf': 23, // Constant Rate Factor (18-28 arası önerilen)
      'preset': 'medium', // ultrafast, superfast, veryfast, faster, fast, medium, slow, slower, veryslow
      'profile': 'baseline', // baseline, main, high
    };
  }
}



