import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../models/hand_region.dart';
import '../widgets/hand_region_widget.dart';
import '../widgets/gradient_background.dart';
import '../services/firebase_service.dart';
import '../services/auth_service.dart';

class NumbnessSelectionScreen extends StatefulWidget {
  const NumbnessSelectionScreen({super.key});

  @override
  State<NumbnessSelectionScreen> createState() => _NumbnessSelectionScreenState();
}

class _NumbnessSelectionScreenState extends State<NumbnessSelectionScreen> {
  Map<String, HandRegionLevel> _selections = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeSelections();
  }

  void _initializeSelections() {
    // Tüm bölgeleri normal olarak başlat
    for (var region in HandRegionData.regions) {
      _selections[region.id] = HandRegionLevel.normal;
    }
  }

  void _onRegionTap(HandRegion region) {
    showDialog(
      context: context,
      builder: (context) => LevelSelectionPopup(
        region: region,
        currentLevel: _selections[region.id] ?? HandRegionLevel.normal,
        onLevelSelected: (level) {
          setState(() {
            _selections[region.id] = level;
          });
          _saveToFirebase();
        },
      ),
    );
  }

  Future<void> _saveToFirebase() async {
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final firebaseService = Provider.of<FirebaseService>(context, listen: false);
      
      final uid = authService.currentUser?.uid;
      if (uid == null) {
        _showErrorDialog('Kullanıcı oturumu bulunamadı');
        return;
      }

      // Seçimleri Firebase'e kaydet
      final result = await firebaseService.saveNumbness(uid, _selections);
      
      if (result) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Uyuşma bölgeleri kaydedildi'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        _showErrorDialog('Kayıt işlemi başarısız oldu');
      }
    } catch (e) {
      _showErrorDialog('Hata: $e');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hata'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  void _continueToNext() async {
    print('Devam butonuna basıldı');
    
    // Direkt navigasyon testi
    if (mounted) {
      print('Parestezi sayfasına geçiliyor...');
      context.go('/parestezia-selection');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF44CDDE), // Python projesindeki #44cdde
              Color(0xFF20A2AB), // Python projesindeki #20a2ab
              Color(0xFF129196), // Python projesindeki #129196
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Üst şerit ve başlık - Python kodundaki gibi
              Container(
                height: MediaQuery.of(context).size.height * 0.10,
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.04,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'KARPAL TÜNEL SENDROMU TEŞHİSİ UYGULAMASI',
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.015,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Image.asset(
                      'assets/images/cerrahpasa_logo.png',
                      height: MediaQuery.of(context).size.height * 0.07,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              ),
              
              // Ana başlık - Python kodundaki gibi
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'UYUŞMA BÖLGELERİNİ ve SEVİYELERİNİ SEÇİNİZ',
                  style: TextStyle(
                    fontSize: 24, // Başlık boyutunu büyüttük
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // El bölgeleri - Python kodundaki konumlandırmaya göre
              Expanded(
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 3.0,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.3, // El görselini çok daha yukarı taşıdık
                    child: Stack(
                      children: [
                        // Her el bölgesi ayrı bir widget olarak - Python kodundaki gibi
                        ...HandRegionData.regions.map((region) {
                          return HandRegionWidget(
                            region: HandRegion(
                              id: region.id,
                              name: region.name,
                              x: region.x,
                              y: region.y,
                              width: region.width,
                              height: region.height,
                              level: _selections[region.id] ?? HandRegionLevel.normal,
                            ),
                            currentLevel: _selections[region.id] ?? HandRegionLevel.normal,
                            onRegionTap: _onRegionTap,
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Devam butonu - Python kodundaki gibi
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.2,
                  height: MediaQuery.of(context).size.height * 0.07,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _continueToNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF99FF99), // Python kodundaki 0.6,1,0.6,1
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                            ),
                          )
                        : const Text(
                            'Devam',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}