import 'dart:async';
import 'package:flutter/foundation.dart';

class TestSessionService extends ChangeNotifier {
  static const int _backgroundTimeoutSeconds = 10;
  Timer? _backgroundTimer;
  bool _isTestActive = false;
  String? _currentTestStep;
  DateTime? _lastActiveTime;

  bool get isTestActive => _isTestActive;
  String? get currentTestStep => _currentTestStep;

  void startTest() {
    _isTestActive = true;
    _lastActiveTime = DateTime.now();
    _resetBackgroundTimer();
    notifyListeners();
  }

  void updateTestStep(String step) {
    _currentTestStep = step;
    _lastActiveTime = DateTime.now();
    _resetBackgroundTimer();
    notifyListeners();
  }

  void pauseTest() {
    _backgroundTimer?.cancel();
    _isTestActive = false;
    _currentTestStep = null;
    notifyListeners();
  }

  void resumeTest() {
    if (_lastActiveTime != null) {
      final timeSinceLastActive = DateTime.now().difference(_lastActiveTime!);
      if (timeSinceLastActive.inSeconds > _backgroundTimeoutSeconds) {
        // Test süresi aşıldı, sıfırla
        resetTest();
      } else {
        _isTestActive = true;
        _resetBackgroundTimer();
        notifyListeners();
      }
    }
  }

  void resetTest() {
    _backgroundTimer?.cancel();
    _isTestActive = false;
    _currentTestStep = null;
    _lastActiveTime = null;
    notifyListeners();
  }

  void _resetBackgroundTimer() {
    _backgroundTimer?.cancel();
    _backgroundTimer = Timer(Duration(seconds: _backgroundTimeoutSeconds), () {
      if (_isTestActive) {
        resetTest();
        if (kDebugMode) {
          print('Test reset due to background timeout');
        }
      }
    });
  }

  @override
  void dispose() {
    _backgroundTimer?.cancel();
    super.dispose();
  }
}

