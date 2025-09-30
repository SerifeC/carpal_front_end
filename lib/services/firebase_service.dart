import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/hand_region.dart';

class FirebaseService extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Test sonuçlarını kaydet
  Future<void> saveTestResult(Map<String, dynamic> testData) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('Kullanıcı giriş yapmamış');

      await _firestore
          .collection('test_results')
          .doc(user.uid)
          .collection('results')
          .add({
        ...testData,
        'timestamp': FieldValue.serverTimestamp(),
        'userId': user.uid,
      });
    } catch (e) {
      if (kDebugMode) {
        print('Test sonucu kaydetme hatası: $e');
      }
      rethrow;
    }
  }

  // Test sonuçlarını getir
  Future<List<Map<String, dynamic>>> getTestResults() async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('Kullanıcı giriş yapmamış');

      final QuerySnapshot snapshot = await _firestore
          .collection('test_results')
          .doc(user.uid)
          .collection('results')
          .orderBy('timestamp', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          ...data,
        };
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Test sonuçları getirme hatası: $e');
      }
      rethrow;
    }
  }

  // Kullanıcı profilini kaydet
  Future<void> saveUserProfile(Map<String, dynamic> profileData) async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('Kullanıcı giriş yapmamış');

      await _firestore
          .collection('user_profiles')
          .doc(user.uid)
          .set(profileData, SetOptions(merge: true));
    } catch (e) {
      if (kDebugMode) {
        print('Profil kaydetme hatası: $e');
      }
      rethrow;
    }
  }

  // Kullanıcı profilini getir
  Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('Kullanıcı giriş yapmamış');

      final DocumentSnapshot doc = await _firestore
          .collection('user_profiles')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        return doc.data() as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Profil getirme hatası: $e');
      }
      rethrow;
    }
  }

  // Uyuşma bölgelerini kaydet (Python projesi formatında)
  Future<bool> saveNumbness(String uid, Map<String, HandRegionLevel> selections) async {
    try {
      // HandRegionLevel enum'larını sayısal değerlere çevir (Python projesi gibi)
      Map<String, int> numericSelections = {};
      selections.forEach((key, value) {
        switch (value) {
          case HandRegionLevel.normal:
            numericSelections[key] = 0;
            break;
          case HandRegionLevel.hafif:
            numericSelections[key] = 1;
            break;
          case HandRegionLevel.orta:
            numericSelections[key] = 2;
            break;
          case HandRegionLevel.siddetli:
            numericSelections[key] = 3;
            break;
        }
      });

      // Python projesindeki gibi test session içinde kaydet
      await _firestore
          .collection('test_sessions')
          .doc(uid)
          .set({
        'numbness_selections': numericSelections,
        'numbness_timestamp': FieldValue.serverTimestamp(),
        'user_id': uid,
        'test_type': 'hand_region_selection',
      }, SetOptions(merge: true));

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Uyuşma bölgeleri kaydetme hatası: $e');
      }
      return false;
    }
  }

  // Parestezi bölgelerini kaydet (Python projesi formatında)
  Future<bool> saveParestezia(String uid, Map<String, HandRegionLevel> selections) async {
    try {
      // HandRegionLevel enum'larını sayısal değerlere çevir
      Map<String, int> numericSelections = {};
      selections.forEach((key, value) {
        switch (value) {
          case HandRegionLevel.normal:
            numericSelections[key] = 0;
            break;
          case HandRegionLevel.hafif:
            numericSelections[key] = 1;
            break;
          case HandRegionLevel.orta:
            numericSelections[key] = 2;
            break;
          case HandRegionLevel.siddetli:
            numericSelections[key] = 3;
            break;
        }
      });

      await _firestore
          .collection('test_sessions')
          .doc(uid)
          .set({
        'parestezia_selections': numericSelections,
        'parestezia_timestamp': FieldValue.serverTimestamp(),
        'user_id': uid,
        'test_type': 'hand_region_selection',
      }, SetOptions(merge: true));

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Parestezi bölgeleri kaydetme hatası: $e');
      }
      return false;
    }
  }

  // Ağrı bölgelerini kaydet (Python projesi formatında)
  Future<bool> savePain(String uid, Map<String, HandRegionLevel> selections) async {
    try {
      // HandRegionLevel enum'larını sayısal değerlere çevir
      Map<String, int> numericSelections = {};
      selections.forEach((key, value) {
        switch (value) {
          case HandRegionLevel.normal:
            numericSelections[key] = 0;
            break;
          case HandRegionLevel.hafif:
            numericSelections[key] = 1;
            break;
          case HandRegionLevel.orta:
            numericSelections[key] = 2;
            break;
          case HandRegionLevel.siddetli:
            numericSelections[key] = 3;
            break;
        }
      });

      await _firestore
          .collection('test_sessions')
          .doc(uid)
          .set({
        'pain_selections': numericSelections,
        'pain_timestamp': FieldValue.serverTimestamp(),
        'user_id': uid,
        'test_type': 'hand_region_selection',
      }, SetOptions(merge: true));

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Ağrı bölgeleri kaydetme hatası: $e');
      }
      return false;
    }
  }

  // MediaPipe test sonuçlarını kaydet (Python projesi formatında)
  Future<bool> saveMediaPipeResults(String uid, Map<String, dynamic> testData) async {
    try {
      await _firestore
          .collection('test_sessions')
          .doc(uid)
          .set({
        'mediapipe_results': testData,
        'mediapipe_timestamp': FieldValue.serverTimestamp(),
        'user_id': uid,
        'test_type': 'mediapipe_analysis',
      }, SetOptions(merge: true));

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('MediaPipe sonuçları kaydetme hatası: $e');
      }
      return false;
    }
  }

  // Phalen test sonuçlarını kaydet
  Future<bool> savePhalenTest(String uid, String testType, Map<String, dynamic> testData) async {
    try {
      await _firestore
          .collection('test_sessions')
          .doc(uid)
          .set({
        '${testType}_results': testData,
        '${testType}_timestamp': FieldValue.serverTimestamp(),
        'user_id': uid,
        'test_type': 'phalen_test',
      }, SetOptions(merge: true));

      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Phalen test kaydetme hatası: $e');
      }
      return false;
    }
  }

  // El bölgeleri verilerini getir
  Future<Map<String, dynamic>?> getHandRegions(String uid) async {
    try {
      final DocumentSnapshot doc = await _firestore
          .collection('test_sessions')
          .doc(uid)
          .get();

      if (doc.exists) {
        return doc.data() as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('El bölgeleri getirme hatası: $e');
      }
      return null;
    }
  }
}
