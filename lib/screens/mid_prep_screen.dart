import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import '../widgets/gradient_background.dart';

class MidPrepScreen extends StatefulWidget {
  const MidPrepScreen({super.key});

  @override
  State<MidPrepScreen> createState() => _MidPrepScreenState();
}

class _MidPrepScreenState extends State<MidPrepScreen> {
  int _countdown = 3;
  bool _isTestActive = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTest();
  }

  void _startTest() {
    setState(() {
      _isTestActive = true;
    });
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      print('Middle Prep - Timer çalışıyor, countdown: $_countdown');
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
        print('Middle Prep - Kalan süre: $_countdown');
      } else {
        _timer?.cancel();
        print('Middle Prep - Süre bitti, record sayfasına geçiliyor...');
        _finishTest();
      }
    });
  }

  void _finishTest() async {
    print('Middle Prep - _finishTest çağrıldı');
    
    if (!mounted) {
      print('Middle Prep - Widget mounted değil, çıkılıyor');
      return;
    }
    
    print('Middle Prep - Widget mounted, sayfa geçişi yapılıyor');
    
    // Test bitti, middle record sayfasına git (ÖNCELİK)
    print('Middle Prep - /mid-record sayfasına geçiş yapılıyor...');
    context.go('/mid-record');
    print('Middle Prep - context.go başarılı');
    
    // Test durumunu güncelle (ARKA PLAN)
    if (mounted) {
      setState(() {
        _isTestActive = false;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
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
                  'Orta Parmağı Testi Hazırlığı',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                
                // Icon görseli
                Image.asset(
                  'assets/images/mid.png',
                  width: 250,
                  height: 250,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 40),
                
                // Geri sayım dairesi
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
                  _isTestActive ? 'Hazırlık devam ediyor...' : 'Hazırlık tamamlandı!',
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