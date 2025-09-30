import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/language_service.dart';
import '../services/test_session_service.dart';

class HandRegionSelectionNewScreen extends StatefulWidget {
  const HandRegionSelectionNewScreen({super.key});

  @override
  State<HandRegionSelectionNewScreen> createState() => _HandRegionSelectionNewScreenState();
}

class _HandRegionSelectionNewScreenState extends State<HandRegionSelectionNewScreen> {
  int _currentStep = 0;
  final List<String> _steps = ['numbness', 'tingling', 'pain'];
  Map<String, List<String>> _selectedRegions = {
    'numbness': [],
    'tingling': [],
    'pain': [],
  };
  
  // El bölgeleri
  final List<String> _handRegions = [
    'Thumb', 'Index', 'Middle', 'Ring', 'Pinky',
    'Palm', 'Back of Hand', 'Wrist'
  ];

  @override
  void initState() {
    super.initState();
    // Test oturumunu güncelle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final testSession = Provider.of<TestSessionService>(context, listen: false);
      testSession.updateTestStep('hand_region_selection');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<LanguageService, TestSessionService>(
      builder: (context, languageService, testSession, child) {
        return Scaffold(
          body: GradientBackground(
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                    // Progress bar
                    LinearProgressIndicator(
                      value: (_currentStep + 1) / _steps.length,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    const SizedBox(height: 30),
                    
                    // Başlık
                    Text(
                      _getStepTitle(languageService),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // El görseli
                    Image.asset(
                      'assets/images/hand_position.png',
                      width: 250,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    
                    // Bölge seçim butonları
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _handRegions.map((region) => 
                        GestureDetector(
                          onTap: () => _toggleRegion(region),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: _selectedRegions[_steps[_currentStep]]!.contains(region)
                                  ? Colors.blue.withOpacity(0.8)
                                  : Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              region,
                              style: TextStyle(
                                color: _selectedRegions[_steps[_currentStep]]!.contains(region)
                                    ? Colors.white
                                    : Colors.white70,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ).toList(),
                    ),
                    
                    // Seçilen bölgeler
                    if (_selectedRegions[_steps[_currentStep]]!.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(15),
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Text(
                              languageService.getText('selected_areas'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _selectedRegions[_steps[_currentStep]]!
                                  .map((region) => Chip(
                                        label: Text(region),
                                        backgroundColor: Colors.white.withOpacity(0.8),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    
                    // Butonlar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (_currentStep > 0)
                          RoundedButton(
                            text: languageService.getText('previous'),
                            onPressed: () {
                              setState(() {
                                _currentStep--;
                              });
                            },
                            width: 120,
                            height: 50,
                            backgroundColor: Colors.grey.withOpacity(0.8),
                            textColor: Colors.white,
                          )
                        else
                          const SizedBox(width: 120),
                        
                        RoundedButton(
                          text: _currentStep == _steps.length - 1 
                            ? languageService.getText('continue')
                            : languageService.getText('next'),
                          onPressed: () {
                            if (_currentStep == _steps.length - 1) {
                              // Son adım - 2. Phalen testine git
                              context.go('/phalen-test-2-prep');
                            } else {
                              setState(() {
                                _currentStep++;
                              });
                            }
                          },
                          width: 120,
                          height: 50,
                          backgroundColor: Colors.blue.withOpacity(0.8),
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _toggleRegion(String region) {
    setState(() {
      final currentStepRegions = _selectedRegions[_steps[_currentStep]]!;
      if (currentStepRegions.contains(region)) {
        currentStepRegions.remove(region);
      } else {
        currentStepRegions.add(region);
      }
    });
  }

  String _getStepTitle(LanguageService languageService) {
    switch (_steps[_currentStep]) {
      case 'numbness':
        return languageService.getText('select_numbness_area');
      case 'tingling':
        return languageService.getText('select_tingling_area');
      case 'pain':
        return languageService.getText('select_pain_area');
      default:
        return '';
    }
  }
}
