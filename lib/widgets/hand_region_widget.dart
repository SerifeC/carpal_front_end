import 'package:flutter/material.dart';
import '../models/hand_region.dart';

class HandRegionWidget extends StatefulWidget {
  final HandRegion region;
  final Function(HandRegion) onRegionTap;
  final HandRegionLevel currentLevel;

  const HandRegionWidget({
    super.key,
    required this.region,
    required this.onRegionTap,
    required this.currentLevel,
  });

  @override
  State<HandRegionWidget> createState() => _HandRegionWidgetState();
}

class _HandRegionWidgetState extends State<HandRegionWidget> {
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Positioned(
      left: widget.region.x * screenSize.width,
      top: widget.region.y * screenSize.height,
      child: GestureDetector(
        onTap: () => widget.onRegionTap(widget.region),
        child: Container(
          width: widget.region.width * screenSize.width,
          height: widget.region.height * screenSize.height,
          child: Image.asset(
            _getImagePath(),
            width: widget.region.width * screenSize.width,
            height: widget.region.height * screenSize.height,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              // Görsel bulunamazsa placeholder göster
              return Container(
                width: widget.region.width * screenSize.width,
                height: widget.region.height * screenSize.height,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  border: Border.all(color: Colors.grey, width: 1),
                ),
                child: Center(
                  child: Text(
                    widget.region.name,
                    style: const TextStyle(fontSize: 8),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String _getImagePath() {
    switch (widget.currentLevel) {
      case HandRegionLevel.normal:
        return 'assets/bolgeler_normal/${widget.region.id}.png';
      case HandRegionLevel.hafif:
        return 'assets/bolgeler_hafif/${widget.region.id}.png';
      case HandRegionLevel.orta:
        return 'assets/bolgeler_orta/${widget.region.id}.png';
      case HandRegionLevel.siddetli:
        return 'assets/bolgeler_siddetli/${widget.region.id}.png';
    }
  }
}

// Python kodundaki popup tasarımını Flutter'a çevirdim
class LevelSelectionPopup extends StatelessWidget {
  final HandRegion region;
  final HandRegionLevel currentLevel;
  final Function(HandRegionLevel) onLevelSelected;

  const LevelSelectionPopup({
    super.key,
    required this.region,
    required this.currentLevel,
    required this.onLevelSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 240,
        height: 175,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF2), // Python kodundaki rgba: 1, 0.984, 0.949, 1
          borderRadius: BorderRadius.circular(28), // Python kodundaki radius: 28
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // X (kapat) butonu - Python kodundaki gibi
            Positioned(
              top: 3,
              right: 3,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: CustomPaint(
                    painter: XButtonPainter(),
                  ),
                ),
              ),
            ),
            
            // Ana içerik
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 14, right: 14, bottom: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Hafif Seviye
                  _buildLevelOption(
                    context,
                    'Hafif Seviye',
                    const Color(0xFFFFB3CC), // Python kodundaki rgba: 1, 0.7, 0.8, 1
                    HandRegionLevel.hafif,
                  ),
                  const SizedBox(height: 8),
                  
                  // Orta Seviye
                  _buildLevelOption(
                    context,
                    'Orta Seviye',
                    const Color(0xFFFF8080), // Python kodundaki rgba: 1, 0.5, 0.5, 1
                    HandRegionLevel.orta,
                  ),
                  const SizedBox(height: 8),
                  
                  // Şiddetli Seviye
                  _buildLevelOption(
                    context,
                    'Şiddetli Seviye',
                    const Color(0xFFFF4D4D), // Python kodundaki rgba: 1, 0.3, 0.3, 1
                    HandRegionLevel.siddetli,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelOption(BuildContext context, String text, Color color, HandRegionLevel level) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
        onLevelSelected(level);
      },
      child: Container(
        height: 24,
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7), // Python kodundaki rgba: .97, .97, .97, 1
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black, width: 1.2),
        ),
        child: Row(
          children: [
            const SizedBox(width: 1),
            Container(
              width: 18,
              child: Center(
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// X butonu için CustomPainter
class XButtonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke;

    // X çizgileri
    canvas.drawLine(
      Offset(5, 5),
      Offset(size.width - 5, size.height - 5),
      paint,
    );
    canvas.drawLine(
      Offset(5, size.height - 5),
      Offset(size.width - 5, 5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}