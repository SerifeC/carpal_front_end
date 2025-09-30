import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/language_service.dart';
import '../services/test_session_service.dart';

class ResultsNewScreen extends StatefulWidget {
  const ResultsNewScreen({super.key});

  @override
  State<ResultsNewScreen> createState() => _ResultsNewScreenState();
}

class _ResultsNewScreenState extends State<ResultsNewScreen> {
  bool _isAnalyzing = true;
  Map<String, dynamic> _leftHandResults = {};
  Map<String, dynamic> _rightHandResults = {};

  @override
  void initState() {
    super.initState();
    // Test oturumunu güncelle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final testSession = Provider.of<TestSessionService>(context, listen: false);
      testSession.updateTestStep('results');
    });
    _startAnalysis();
  }

  void _startAnalysis() async {
    // 3 saniye analiz simülasyonu
    await Future.delayed(const Duration(seconds: 3));
    
    if (mounted) {
      setState(() {
        _isAnalyzing = false;
        _leftHandResults = {
          'disease': 'Karpal Tünel Sendromu',
          'severity': 'Orta',
          'confidence': 85,
          'recommendation': 'Doktor kontrolü önerilir',
        };
        _rightHandResults = {
          'disease': 'Karpal Tünel Sendromu',
          'severity': 'Hafif',
          'confidence': 72,
          'recommendation': 'Takip edilmeli',
        };
      });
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
                      children: [
                    // Başlık
                    Text(
                      languageService.getText('prediction'),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 30),
                    
                    if (_isAnalyzing) ...[
                      // Analiz ediliyor
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              languageService.getText('analyzing'),
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      // Sonuçlar
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              // Sol el sonuçları
                              _buildHandResults(
                                languageService.getText('left_hand'),
                                _leftHandResults,
                                Colors.blue,
                              ),
                              const SizedBox(height: 20),
                              
                              // Sağ el sonuçları
                              _buildHandResults(
                                languageService.getText('right_hand'),
                                _rightHandResults,
                                Colors.green,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Butonlar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          RoundedButton(
                            text: languageService.getText('start'),
                            onPressed: () => context.go('/main-menu'),
                            width: 150,
                            height: 50,
                            backgroundColor: Colors.blue.withOpacity(0.8),
                            textColor: Colors.white,
                          ),
                          RoundedButton(
                            text: languageService.getText('history'),
                            onPressed: () => context.go('/history'),
                            width: 150,
                            height: 50,
                            backgroundColor: Colors.green.withOpacity(0.8),
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ],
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

  Widget _buildHandResults(String title, Map<String, dynamic> results, Color color) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.8),
              color.withOpacity(0.6),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            
            _buildResultRow('Hastalık:', results['disease'] ?? 'Bilinmiyor'),
            _buildResultRow('Şiddet:', results['severity'] ?? 'Bilinmiyor'),
            _buildResultRow('Güven:', '${results['confidence'] ?? 0}%'),
            _buildResultRow('Öneri:', results['recommendation'] ?? 'Bilinmiyor'),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
