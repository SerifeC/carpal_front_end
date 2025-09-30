import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/language_service.dart';
import '../services/test_session_service.dart';

class PhalenTest1PrepScreen extends StatefulWidget {
  const PhalenTest1PrepScreen({super.key});

  @override
  State<PhalenTest1PrepScreen> createState() => _PhalenTest1PrepScreenState();
}

class _PhalenTest1PrepScreenState extends State<PhalenTest1PrepScreen> {
  @override
  void initState() {
    super.initState();
    // Test oturumunu başlat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final testSession = Provider.of<TestSessionService>(context, listen: false);
      testSession.startTest();
      testSession.updateTestStep('phalen_test_1_prep');
    });
    _startCountdown();
  }

  _startCountdown() async {
    // 3 saniye bekle
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      context.go('/phalen-test-1');
    }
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
                    // Ana görsel
                    Image.asset(
                      'assets/images/phalen.png',
                      width: 300,
                      height: 300,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 40),
                    
                    // Hazırlık metni
                    Text(
                      languageService.getText('prepare_hands'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Geri sayım göstergesi
                    const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    const SizedBox(height: 20),
                    
                    Text(
                      languageService.getText('countdown'),
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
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
}
