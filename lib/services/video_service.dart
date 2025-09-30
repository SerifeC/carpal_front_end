import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

class VideoService {
  static Future<String> getVideoFilename(String testName, String userId) async {
    final now = DateTime.now();
    final timestamp = '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    
    final cleanTestName = testName.toLowerCase().replaceAll(' ', '_');
    final filename = '${cleanTestName}_$timestamp.mp4';
    
    return filename;
  }

  static Future<String> getLocalVideoPath(String testName, String userId) async {
    final filename = await getVideoFilename(testName, userId);
    final directory = await getApplicationDocumentsDirectory();
    final videosDir = Directory('${directory.path}/videos/$userId');
    
    if (!await videosDir.exists()) {
      await videosDir.create(recursive: true);
    }
    
    return '${videosDir.path}/$filename';
  }

  static Future<String> uploadVideoToFirebase(String localPath, String testName, String userId) async {
    try {
      final filename = await getVideoFilename(testName, userId);
      final firebasePath = 'videos/$userId/$filename';
      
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
}



