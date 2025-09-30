import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';

class PhalenTestScreen extends StatefulWidget {
  const PhalenTestScreen({super.key});

  @override
  State<PhalenTestScreen> createState() => _PhalenTestScreenState();
}

class _PhalenTestScreenState extends State<PhalenTestScreen> {
  int _currentStep = 0;
  final List<String> _steps = [
    'Phalen Testi Hazırlık',
    'Test Açıklaması',
    'Test Başlatma',
    'Test Sonucu',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phalen Testi'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // İlerleme göstergesi
                LinearProgressIndicator(
                  value: (_currentStep + 1) / _steps.length,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                const SizedBox(height: 30),
                
                // Ana içerik
                Expanded(
                  child: _buildStepContent(),
                ),
                
                // Butonlar
                Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: RoundedButton(
                          text: 'Geri',
                          onPressed: () {
                            setState(() {
                              _currentStep--;
                            });
                          },
                          backgroundColor: Colors.grey,
                        ),
                      ),
                    if (_currentStep > 0) const SizedBox(width: 10),
                    Expanded(
                      child: RoundedButton(
                        text: _currentStep == _steps.length - 1 ? 'Tamamla' : 'İleri',
                        onPressed: () {
                          if (_currentStep == _steps.length - 1) {
                            context.go('/results');
                          } else {
                            setState(() {
                              _currentStep++;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildPreparationStep();
      case 1:
        return _buildInstructionStep();
      case 2:
        return _buildTestStep();
      case 3:
        return _buildResultStep();
      default:
        return const SizedBox();
    }
  }

  Widget _buildPreparationStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.touch_app,
            size: 80,
            color: Colors.blue,
          ),
          const SizedBox(height: 20),
          const Text(
            'Phalen Testi Hazırlık',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Bu test için ellerinizi 60 saniye boyunca belirli bir pozisyonda tutmanız gerekecek.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.info,
            size: 80,
            color: Colors.blue,
          ),
          const SizedBox(height: 20),
          const Text(
            'Test Açıklaması',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '1. Ellerinizi önünüzde birleştirin\n2. Bileklerinizi 90 derece bükün\n3. 60 saniye bekleyin\n4. Uyuşma veya karıncalanma hissediyorsanız bildirin',
            textAlign: TextAlign.left,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTestStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.timer,
            size: 80,
            color: Colors.blue,
          ),
          const SizedBox(height: 20),
          const Text(
            'Test Başlatılıyor',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Hazır olduğunuzda "Başlat" butonuna basın ve 60 saniye bekleyin.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildResultStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.check_circle,
            size: 80,
            color: Colors.green,
          ),
          const SizedBox(height: 20),
          const Text(
            'Test Tamamlandı',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Test sonuçlarınız kaydedildi. Sonuçlar sayfasından detayları görebilirsiniz.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
