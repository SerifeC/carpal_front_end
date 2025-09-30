import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/gradient_background.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Simüle edilmiş test geçmişi
    final List<Map<String, dynamic>> testHistory = [
      {
        'date': '2024-09-05',
        'time': '14:30',
        'phalenResult': 'Normal',
        'motionResult': 'Hafif Anomali',
        'overall': 'Düşük Risk',
      },
      {
        'date': '2024-09-03',
        'time': '10:15',
        'phalenResult': 'Hafif Anomali',
        'motionResult': 'Normal',
        'overall': 'Orta Risk',
      },
      {
        'date': '2024-09-01',
        'time': '16:45',
        'phalenResult': 'Normal',
        'motionResult': 'Normal',
        'overall': 'Düşük Risk',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Geçmişi'),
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
                // Başlık
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.history,
                        size: 30,
                        color: Colors.blue,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Test Geçmişi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                
                // Test listesi
                Expanded(
                  child: ListView.builder(
                    itemCount: testHistory.length,
                    itemBuilder: (context, index) {
                      final test = testHistory[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _getColorForResult(test['overall']),
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text('${test['date']} - ${test['time']}'),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Phalen: ${test['phalenResult']}'),
                              Text('Hareket: ${test['motionResult']}'),
                              Text(
                                'Genel: ${test['overall']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _getColorForResult(test['overall']),
                                ),
                              ),
                            ],
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            // Test detayına git
                            _showTestDetails(context, test);
                          },
                        ),
                      );
                    },
                  ),
                ),
                
                // Yeni test butonu
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 20),
                  child: ElevatedButton(
                    onPressed: () => context.go('/main-menu'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Yeni Test Yap',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getColorForResult(String result) {
    switch (result) {
      case 'Düşük Risk':
        return Colors.green;
      case 'Orta Risk':
        return Colors.orange;
      case 'Yüksek Risk':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showTestDetails(BuildContext context, Map<String, dynamic> test) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Test Detayı - ${test['date']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tarih: ${test['date']}'),
            Text('Saat: ${test['time']}'),
            const SizedBox(height: 10),
            Text('Phalen Testi: ${test['phalenResult']}'),
            Text('Hareket Testi: ${test['motionResult']}'),
            Text('Genel Değerlendirme: ${test['overall']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}
