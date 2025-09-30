enum HandRegionLevel {
  normal,
  hafif,
  orta,
  siddetli,
}

class HandRegion {
  final String id;
  final String name;
  final double x;
  final double y;
  final double width;
  final double height;
  HandRegionLevel level;

  HandRegion({
    required this.id,
    required this.name,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.level = HandRegionLevel.normal,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
      'level': level.name,
    };
  }

  factory HandRegion.fromMap(Map<String, dynamic> map) {
    return HandRegion(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      x: map['x']?.toDouble() ?? 0.0,
      y: map['y']?.toDouble() ?? 0.0,
      width: map['width']?.toDouble() ?? 0.0,
      height: map['height']?.toDouble() ?? 0.0,
      level: HandRegionLevel.values.firstWhere(
        (e) => e.name == map['level'],
        orElse: () => HandRegionLevel.normal,
      ),
    );
  }
}

class HandRegionData {
  // Puzzle mantığı ile düzenlenmiş konumlar - daha az yukarı taşındı
  static final List<HandRegion> regions = [
    // === SAĞ EL (Sol tarafta) ===
    
    // --- Sağ Bilek ---
    HandRegion(
      id: 'palm_right_wrist',
      name: 'Sağ Bilek',
      x: 0.15,
      y: 0.20,
      width: 0.15,
      height: 0.12,
    ),
    
    // --- Sağ Avuç Medium ---
    HandRegion(
      id: 'palm_right_medium_01',
      name: 'Sağ Avuç Orta 1',
      x: 0.122,
      y: 0.15,
      width: 0.20,
      height: 0.15,
    ),
    HandRegion(
      id: 'palm_right_medium_02',
      name: 'Sağ Avuç Orta 2',
      x: 0.242,
      y: 0.15,
      width: 0.12,
      height: 0.15,
    ),
    
    // --- Sağ Avuç Üst ---
    HandRegion(
      id: 'palm_right_01',
      name: 'Sağ Avuç Üst 1',
      x: 0.111,
      y: 0.142,
      width: 0.07,
      height: 0.08,
    ),
    HandRegion(
      id: 'palm_right_02',
      name: 'Sağ Avuç Üst 2',
      x: 0.15,
      y: 0.121,
      width: 0.08,
      height: 0.09,
    ),
    HandRegion(
      id: 'palm_right_03',
      name: 'Sağ Avuç Üst 3',
      x: 0.218,
      y: 0.125,
      width: 0.07,
      height: 0.08,
    ),
    HandRegion(
      id: 'palm_right_04',
      name: 'Sağ Avuç Üst 4',
      x: 0.269,
      y: 0.127,
      width: 0.08,
      height: 0.08,
    ),
    
    // --- Sağ Başparmak ---
    HandRegion(
      id: 'right_thumb_base',
      name: 'Sağ Başparmak Dip',
      x: 0.334,
      y: 0.172,
      width: 0.08,
      height: 0.10,
    ),
    HandRegion(
      id: 'right_thumb_mid',
      name: 'Sağ Başparmak Orta',
      x: 0.37,
      y: 0.147,
      width: 0.10,
      height: 0.09,
    ),
    HandRegion(
      id: 'right_thumb_tip',
      name: 'Sağ Başparmak Uç',
      x: 0.41,
      y: 0.13,
      width: 0.09,
      height: 0.07,
    ),
    
    // --- Sağ İşaret Parmağı ---
    HandRegion(
      id: 'right_index_base',
      name: 'Sağ İşaret Dip',
      x: 0.285,
      y: 0.075,
      width: 0.10,
      height: 0.12,
    ),
    HandRegion(
      id: 'right_index_mid',
      name: 'Sağ İşaret Orta',
      x: 0.322,
      y: 0.055,
      width: 0.08,
      height: 0.07,
    ),
    HandRegion(
      id: 'right_index_tip',
      name: 'Sağ İşaret Uç',
      x: 0.346,
      y: 0.035,
      width: 0.061,
      height: 0.06,
    ),
    
    // --- Sağ Orta Parmak ---
    HandRegion(
      id: 'right_middle_base',
      name: 'Sağ Orta Dip',
      x: 0.215,
      y: 0.06,
      width: 0.08,
      height: 0.11,
    ),
    HandRegion(
      id: 'right_middle_mid',
      name: 'Sağ Orta Orta',
      x: 0.225,
      y: 0.032,
      width: 0.06,
      height: 0.08,
    ),
    HandRegion(
      id: 'right_middle_tip',
      name: 'Sağ Orta Uç',
      x: 0.228,
      y: 0.012,
      width: 0.05,
      height: 0.06,
    ),
    
    // --- Sağ Yüzük Parmağı ---
    HandRegion(
      id: 'right_ring_base',
      name: 'Sağ Yüzük Dip',
      x: 0.135,
      y: 0.084,
      width: 0.08,
      height: 0.10,
    ),
    HandRegion(
      id: 'right_ring_mid',
      name: 'Sağ Yüzük Orta',
      x: 0.11,
      y: 0.064,
      width: 0.07,
      height: 0.07,
    ),
    HandRegion(
      id: 'right_ring_tip',
      name: 'Sağ Yüzük Uç',
      x: 0.1,
      y: 0.045,
      width: 0.06,
      height: 0.05,
    ),
    
    // --- Sağ Serçe Parmağı ---
    HandRegion(
      id: 'right_pinky_base',
      name: 'Sağ Serçe Dip',
      x: 0.075,
      y: 0.116,
      width: 0.08,
      height: 0.08,
    ),
    HandRegion(
      id: 'right_pinky_mid',
      name: 'Sağ Serçe Orta',
      x: 0.065,
      y: 0.11,
      width: 0.07,
      height: 0.06,
    ),
    HandRegion(
      id: 'right_pinky_tip',
      name: 'Sağ Serçe Uç',
      x: 0.055,
      y: 0.098,
      width: 0.05,
      height: 0.05,
    ),
    
    // === SOL EL (Sağ tarafta) ===
    
    // --- Sol Bilek ---
    HandRegion(
      id: 'palm_left_wrist',
      name: 'Sol Bilek',
      x: 0.705,
      y: 0.20,
      width: 0.15,
      height: 0.12,
    ),
    
    // --- Sol Avuç Medium ---
    HandRegion(
      id: 'palm_left_medium_01',
      name: 'Sol Avuç Orta 1',
      x: 0.68,
      y: 0.15,
      width: 0.20,
      height: 0.15,
    ),
    HandRegion(
      id: 'palm_left_medium_02',
      name: 'Sol Avuç Orta 2',
      x: 0.642,
      y: 0.15,
      width: 0.12,
      height: 0.15,
    ),
    
    // --- Sol Avuç Üst ---
    HandRegion(
      id: 'palm_left_01',
      name: 'Sol Avuç Üst 1',
      x: 0.82,
      y: 0.142,
      width: 0.07,
      height: 0.08,
    ),
    HandRegion(
      id: 'palm_left_02',
      name: 'Sol Avuç Üst 2',
      x: 0.772,
      y: 0.121,
      width: 0.08,
      height: 0.09,
    ),
    HandRegion(
      id: 'palm_left_03',
      name: 'Sol Avuç Üst 3',
      x: 0.713,
      y: 0.125,
      width: 0.07,
      height: 0.08,
    ),
    HandRegion(
      id: 'palm_left_04',
      name: 'Sol Avuç Üst 4',
      x: 0.653,
      y: 0.127,
      width: 0.08,
      height: 0.08,
    ),
    
    // --- Sol Başparmak ---
    HandRegion(
      id: 'left_thumb_base',
      name: 'Sol Başparmak Dip',
      x: 0.592,
      y: 0.172,
      width: 0.08,
      height: 0.10,
    ),
    HandRegion(
      id: 'left_thumb_mid',
      name: 'Sol Başparmak Orta',
      x: 0.535,
      y: 0.147,
      width: 0.10,
      height: 0.09,
    ),
    HandRegion(
      id: 'left_thumb_tip',
      name: 'Sol Başparmak Uç',
      x: 0.505,
      y: 0.13,
      width: 0.09,
      height: 0.07,
    ),
    
    // --- Sol İşaret Parmağı ---
    HandRegion(
      id: 'left_index_base',
      name: 'Sol İşaret Dip',
      x: 0.62,
      y: 0.075,
      width: 0.10,
      height: 0.12,
    ),
    HandRegion(
      id: 'left_index_mid',
      name: 'Sol İşaret Orta',
      x: 0.605,
      y: 0.055,
      width: 0.08,
      height: 0.07,
    ),
    HandRegion(
      id: 'left_index_tip',
      name: 'Sol İşaret Uç',
      x: 0.60,
      y: 0.035,
      width: 0.061,
      height: 0.06,
    ),
    
    // --- Sol Orta Parmak ---
    HandRegion(
      id: 'left_middle_base',
      name: 'Sol Orta Dip',
      x: 0.71,
      y: 0.06,
      width: 0.08,
      height: 0.11,
    ),
    HandRegion(
      id: 'left_middle_mid',
      name: 'Sol Orta Orta',
      x: 0.718,
      y: 0.035,
      width: 0.06,
      height: 0.08,
    ),
    HandRegion(
      id: 'left_middle_tip',
      name: 'Sol Orta Uç',
      x: 0.725,
      y: 0.015,
      width: 0.05,
      height: 0.06,
    ),
    
    // --- Sol Yüzük Parmağı ---
    HandRegion(
      id: 'left_ring_base',
      name: 'Sol Yüzük Dip',
      x: 0.785,
      y: 0.084,
      width: 0.08,
      height: 0.10,
    ),
    HandRegion(
      id: 'left_ring_mid',
      name: 'Sol Yüzük Orta',
      x: 0.817,
      y: 0.013,
      width: 0.07,
      height: 0.07,
    ),
    HandRegion(
      id: 'left_ring_tip',
      name: 'Sol Yüzük Uç',
      x: 0.835,
      y: -0.007,
      width: 0.06,
      height: 0.05,
    ),
    
    // --- Sol Serçe Parmağı ---
    HandRegion(
      id: 'left_pinky_base',
      name: 'Sol Serçe Dip',
      x: 0.85,
      y: 0.116,
      width: 0.08,
      height: 0.08,
    ),
    HandRegion(
      id: 'left_pinky_mid',
      name: 'Sol Serçe Orta',
      x: 0.877,
      y: 0.055,
      width: 0.07,
      height: 0.06,
    ),
    HandRegion(
      id: 'left_pinky_tip',
      name: 'Sol Serçe Uç',
      x: 0.906,
      y: 0.044,
      width: 0.05,
      height: 0.05,
    ),
  ];
}