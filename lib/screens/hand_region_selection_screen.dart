import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/error_handler.dart';

class HandRegionSelectionScreen extends StatefulWidget {
  const HandRegionSelectionScreen({super.key});

  @override
  State<HandRegionSelectionScreen> createState() => _HandRegionSelectionScreenState();
}

class _HandRegionSelectionScreenState extends State<HandRegionSelectionScreen> {
  // Seçilen bölgeler ve seviyeleri
  Map<String, String> _selectedRegions = {}; // regionId -> severity (hafif, orta, ağır)
  
  // El bölgeleri - puzzle şeklinde
  final List<Map<String, dynamic>> _handRegions = [
    // Sol el bölgeleri
    {'id': 'left_thumb_tip', 'name': 'Sol Başparmak Ucu', 'hand': 'left', 'position': const Offset(0.15, 0.2), 'size': const Size(0.08, 0.12)},
    {'id': 'left_thumb_mid', 'name': 'Sol Başparmak Orta', 'hand': 'left', 'position': const Offset(0.12, 0.32), 'size': const Size(0.08, 0.12)},
    {'id': 'left_thumb_base', 'name': 'Sol Başparmak Dip', 'hand': 'left', 'position': const Offset(0.08, 0.44), 'size': const Size(0.08, 0.12)},
    
    {'id': 'left_index_tip', 'name': 'Sol İşaret Ucu', 'hand': 'left', 'position': const Offset(0.25, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'left_index_mid', 'name': 'Sol İşaret Orta', 'hand': 'left', 'position': const Offset(0.25, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'left_index_base', 'name': 'Sol İşaret Dip', 'hand': 'left', 'position': const Offset(0.25, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'left_middle_tip', 'name': 'Sol Orta Ucu', 'hand': 'left', 'position': const Offset(0.35, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'left_middle_mid', 'name': 'Sol Orta Orta', 'hand': 'left', 'position': const Offset(0.35, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'left_middle_base', 'name': 'Sol Orta Dip', 'hand': 'left', 'position': const Offset(0.35, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'left_ring_tip', 'name': 'Sol Yüzük Ucu', 'hand': 'left', 'position': const Offset(0.45, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'left_ring_mid', 'name': 'Sol Yüzük Orta', 'hand': 'left', 'position': const Offset(0.45, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'left_ring_base', 'name': 'Sol Yüzük Dip', 'hand': 'left', 'position': const Offset(0.45, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'left_pinky_tip', 'name': 'Sol Serçe Ucu', 'hand': 'left', 'position': const Offset(0.55, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'left_pinky_mid', 'name': 'Sol Serçe Orta', 'hand': 'left', 'position': const Offset(0.55, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'left_pinky_base', 'name': 'Sol Serçe Dip', 'hand': 'left', 'position': const Offset(0.55, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'left_palm_1', 'name': 'Sol Avuç 1', 'hand': 'left', 'position': const Offset(0.15, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'left_palm_2', 'name': 'Sol Avuç 2', 'hand': 'left', 'position': const Offset(0.30, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'left_palm_3', 'name': 'Sol Avuç 3', 'hand': 'left', 'position': const Offset(0.45, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'left_wrist', 'name': 'Sol Bilek', 'hand': 'left', 'position': const Offset(0.30, 0.70), 'size': const Size(0.20, 0.10)},
    
    // Sağ el bölgeleri
    {'id': 'right_thumb_tip', 'name': 'Sağ Başparmak Ucu', 'hand': 'right', 'position': const Offset(0.85, 0.2), 'size': const Size(0.08, 0.12)},
    {'id': 'right_thumb_mid', 'name': 'Sağ Başparmak Orta', 'hand': 'right', 'position': const Offset(0.82, 0.32), 'size': const Size(0.08, 0.12)},
    {'id': 'right_thumb_base', 'name': 'Sağ Başparmak Dip', 'hand': 'right', 'position': const Offset(0.78, 0.44), 'size': const Size(0.08, 0.12)},
    
    {'id': 'right_index_tip', 'name': 'Sağ İşaret Ucu', 'hand': 'right', 'position': const Offset(0.75, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'right_index_mid', 'name': 'Sağ İşaret Orta', 'hand': 'right', 'position': const Offset(0.75, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'right_index_base', 'name': 'Sağ İşaret Dip', 'hand': 'right', 'position': const Offset(0.75, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'right_middle_tip', 'name': 'Sağ Orta Ucu', 'hand': 'right', 'position': const Offset(0.65, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'right_middle_mid', 'name': 'Sağ Orta Orta', 'hand': 'right', 'position': const Offset(0.65, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'right_middle_base', 'name': 'Sağ Orta Dip', 'hand': 'right', 'position': const Offset(0.65, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'right_ring_tip', 'name': 'Sağ Yüzük Ucu', 'hand': 'right', 'position': const Offset(0.55, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'right_ring_mid', 'name': 'Sağ Yüzük Orta', 'hand': 'right', 'position': const Offset(0.55, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'right_ring_base', 'name': 'Sağ Yüzük Dip', 'hand': 'right', 'position': const Offset(0.55, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'right_pinky_tip', 'name': 'Sağ Serçe Ucu', 'hand': 'right', 'position': const Offset(0.45, 0.15), 'size': const Size(0.08, 0.12)},
    {'id': 'right_pinky_mid', 'name': 'Sağ Serçe Orta', 'hand': 'right', 'position': const Offset(0.45, 0.27), 'size': const Size(0.08, 0.12)},
    {'id': 'right_pinky_base', 'name': 'Sağ Serçe Dip', 'hand': 'right', 'position': const Offset(0.45, 0.39), 'size': const Size(0.08, 0.12)},
    
    {'id': 'right_palm_1', 'name': 'Sağ Avuç 1', 'hand': 'right', 'position': const Offset(0.70, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'right_palm_2', 'name': 'Sağ Avuç 2', 'hand': 'right', 'position': const Offset(0.55, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'right_palm_3', 'name': 'Sağ Avuç 3', 'hand': 'right', 'position': const Offset(0.40, 0.55), 'size': const Size(0.15, 0.15)},
    {'id': 'right_wrist', 'name': 'Sağ Bilek', 'hand': 'right', 'position': const Offset(0.50, 0.70), 'size': const Size(0.20, 0.10)},
  ];

  final List<String> _severityLevels = ['hafif', 'orta', 'ağır'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF5F5DC), // Açık bej header
              Color(0xFF20B2AA), // Teal ana alan
            ],
            stops: [0.15, 0.15],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header - Açık bej
              Container(
                height: 80,
                color: const Color(0xFFF5F5DC),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Karpal Tünel Teşhis Sistemi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/cerrahpasa_logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Ana içerik - Teal
              Expanded(
                child: Container(
                  color: const Color(0xFF20B2AA),
                  child: Stack(
                    children: [
                      // Başlık
                      Positioned(
                        top: 20,
                        left: 0,
                        right: 0,
                        child: const Text(
                          'UYUŞMA BÖLGELERİNİ VE SEVİYELERİNİ SEÇİNİZ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      
                      // El görseli - puzzle şeklinde (zoomlanabilir)
                      Positioned(
                        top: 80,
                        left: 20,
                        right: 20,
                        bottom: 100,
                        child: _buildZoomableHandPuzzle(),
                      ),
                      
                      // Devam butonu
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: Container(
                          width: 120,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xFF90EE90), // Açık yeşil
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(25),
                              onTap: _canSave() ? _saveSelection : null,
                              child: const Center(
                                child: Text(
                                  'Devam',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildZoomableHandPuzzle() {
    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 3.0,
      child: Container(
        width: 800, // Sabit genişlik
        height: 600, // Sabit yükseklik
        decoration: BoxDecoration(
          color: const Color(0xFFFFE4B5), // Açık turuncu el rengi
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              // Gerçek el görselleri - Python projesinden (seçilen seviyeye göre)
              _buildHandImagesWithSelection(),
              
              // Bölgeler - puzzle parçaları
              ..._handRegions.map((region) => _buildRegionPiece(region)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHandPuzzle() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFE4B5), // Açık turuncu el rengi
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // Gerçek el görselleri - Python projesinden (seçilen seviyeye göre)
            _buildHandImagesWithSelection(),
            
            // Bölgeler - puzzle parçaları
            ..._handRegions.map((region) => _buildRegionPiece(region)),
          ],
        ),
      ),
    );
  }

  Widget _buildHandImages() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Sol el
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              'assets/images/bolgeler_normal/sol_el.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // Eğer görsel yoksa basit çizim göster
                return CustomPaint(
                  painter: LeftHandPainter(),
                  size: Size.infinite,
                );
              },
            ),
          ),
        ),
        
        // Sağ el
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              'assets/images/bolgeler_normal/sag_el.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                // Eğer görsel yoksa basit çizim göster
                return CustomPaint(
                  painter: RightHandPainter(),
                  size: Size.infinite,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegionPiece(Map<String, dynamic> region) {
    final isSelected = _selectedRegions.containsKey(region['id']);
    final severity = _selectedRegions[region['id']];
    
    return Positioned(
      left: region['position'].dx * 800, // Sabit genişlik
      top: region['position'].dy * 600, // Sabit yükseklik
      width: region['size'].width * 800, // Sabit genişlik
      height: region['size'].height * 600, // Sabit yükseklik
      child: GestureDetector(
        onTap: () => _showSeverityPopup(region),
        child: Container(
          decoration: BoxDecoration(
            color: _getRegionColor(severity),
            border: Border.all(
              color: isSelected ? Colors.red : Colors.white,
              width: isSelected ? 3 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: isSelected
              ? Center(
                  child: Text(
                    _getSeverityText(severity!),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  // Seçilen seviyeye göre el görselini güncelle
  Widget _buildHandImagesWithSelection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Sol el - seçilen seviyeye göre
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: _getHandImage('left'),
          ),
        ),
        
        // Sağ el - seçilen seviyeye göre
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: _getHandImage('right'),
          ),
        ),
      ],
    );
  }

  Widget _getHandImage(String hand) {
    // Seçilen bölgelerin seviyelerini kontrol et
    final selectedSeverities = _selectedRegions.values.toSet();
    
    String imagePath;
    if (selectedSeverities.isEmpty) {
      // Hiç seçim yoksa normal görsel
      imagePath = 'assets/images/bolgeler_normal/${hand}_el.png';
    } else if (selectedSeverities.contains('ağır')) {
      // Ağır seviye varsa şiddetli görsel
      imagePath = 'assets/images/bolgeler_siddetli/${hand}_el.png';
    } else if (selectedSeverities.contains('orta')) {
      // Orta seviye varsa orta görsel
      imagePath = 'assets/images/bolgeler_orta/${hand}_el.png';
    } else {
      // Sadece hafif seviye varsa hafif görsel
      imagePath = 'assets/images/bolgeler_hafif/${hand}_el.png';
    }

    return Image.asset(
      imagePath,
      width: 300, // Sabit genişlik
      height: 400, // Sabit yükseklik
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        // Eğer görsel yoksa basit çizim göster
        return CustomPaint(
          painter: hand == 'left' ? LeftHandPainter() : RightHandPainter(),
          size: const Size(300, 400),
        );
      },
    );
  }

  Color _getRegionColor(String? severity) {
    switch (severity) {
      case 'hafif':
        return Colors.pink.shade200;
      case 'orta':
        return Colors.pink.shade400;
      case 'ağır':
        return Colors.red.shade400;
      default:
        return Colors.white.withOpacity(0.3);
    }
  }

  String _getSeverityText(String severity) {
    switch (severity) {
      case 'hafif':
        return 'Hafif';
      case 'orta':
        return 'Orta';
      case 'ağır':
        return 'Ağır';
      default:
        return '';
    }
  }

  void _showSeverityPopup(Map<String, dynamic> region) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        contentPadding: const EdgeInsets.all(20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Kapatma butonu
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(
                    Icons.close,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            // Bölge adı
            Text(
              region['name'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            
            // Seviye seçenekleri
            ..._severityLevels.map((level) => _buildSeverityOption(region, level)),
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityOption(Map<String, dynamic> region, String level) {
    final isSelected = _selectedRegions[region['id']] == level;
    
    Color levelColor;
    switch (level) {
      case 'hafif':
        levelColor = Colors.pink.shade200;
        break;
      case 'orta':
        levelColor = Colors.pink.shade400;
        break;
      case 'ağır':
        levelColor = Colors.red.shade400;
        break;
      default:
        levelColor = Colors.grey;
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedRegions.remove(region['id']);
          } else {
            _selectedRegions[region['id']] = level;
          }
        });
        Navigator.of(context).pop();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? levelColor.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? levelColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: levelColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? levelColor : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 14,
                    )
                  : null,
            ),
            const SizedBox(width: 15),
            Text(
              '${level.toUpperCase()} SEVİYE',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? levelColor : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _canSave() {
    return _selectedRegions.isNotEmpty;
  }

  void _saveSelection() {
    if (!_canSave()) return;

    final selectedCount = _selectedRegions.length;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bölge Seçimi Kaydedildi'),
        content: Text('$selectedCount bölge seçildi. Testlere başlayabilirsiniz.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/main-menu');
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}

// Sol el çizimi için CustomPainter
class LeftHandPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    _drawLeftHand(canvas, size, paint);
  }

  void _drawLeftHand(Canvas canvas, Size size, Paint paint) {
    final leftCenter = Offset(size.width * 0.5, size.height * 0.5);
    
    // Sol el avuç içi
    canvas.drawOval(
      Rect.fromCenter(
        center: leftCenter,
        width: size.width * 0.3,
        height: size.height * 0.6,
      ),
      paint,
    );
    
    // Sol el parmaklar
    for (int i = 0; i < 5; i++) {
      final fingerX = leftCenter.dx + (i - 2) * size.width * 0.04;
      final fingerY = leftCenter.dy - size.height * 0.4;
      
      canvas.drawLine(
        Offset(fingerX, leftCenter.dy),
        Offset(fingerX, fingerY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Sağ el çizimi için CustomPainter
class RightHandPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    _drawRightHand(canvas, size, paint);
  }

  void _drawRightHand(Canvas canvas, Size size, Paint paint) {
    final rightCenter = Offset(size.width * 0.5, size.height * 0.5);
    
    // Sağ el avuç içi
    canvas.drawOval(
      Rect.fromCenter(
        center: rightCenter,
        width: size.width * 0.3,
        height: size.height * 0.6,
      ),
      paint,
    );
    
    // Sağ el parmaklar
    for (int i = 0; i < 5; i++) {
      final fingerX = rightCenter.dx + (i - 2) * size.width * 0.04;
      final fingerY = rightCenter.dy - size.height * 0.4;
      
      canvas.drawLine(
        Offset(fingerX, rightCenter.dy),
        Offset(fingerX, fingerY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
