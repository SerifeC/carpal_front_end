import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/auth_service.dart';

class ProfileDescScreen extends StatefulWidget {
  const ProfileDescScreen({super.key});

  @override
  State<ProfileDescScreen> createState() => _ProfileDescScreenState();
}

class _ProfileDescScreenState extends State<ProfileDescScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _birthplaceController = TextEditingController();
  final _handController = TextEditingController();
  final _stageController = TextEditingController();
  bool _consent = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;
    
    if (user != null) {
      _emailController.text = user.email ?? '';
      _nameController.text = user.displayName ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _birthplaceController.dispose();
    _handController.dispose();
    _stageController.dispose();
    super.dispose();
  }

  void _editField(String fieldName, TextEditingController controller) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$fieldName Güncelle'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: fieldName,
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('İptal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {});
            },
            child: Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                // Profil ikonu
                Image.asset(
                  'assets/images/profile.png',
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
                
                const SizedBox(height: 30),
                
                // Profil bilgileri
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow('Ad Soyad', _nameController.text.isEmpty ? 'Belirtilmemiş' : _nameController.text, () => _editField('Ad Soyad', _nameController)),
                      _buildInfoRow('E-mail', _emailController.text.isEmpty ? 'Belirtilmemiş' : _emailController.text, () => _editField('E-mail', _emailController)),
                      _buildInfoRow('Yaş', _ageController.text.isEmpty ? 'Belirtilmemiş' : _ageController.text, () => _editField('Yaş', _ageController)),
                      _buildInfoRow('Doğum Yeri', _birthplaceController.text.isEmpty ? 'Belirtilmemiş' : _birthplaceController.text, () => _editField('Doğum Yeri', _birthplaceController)),
                      _buildInfoRow('Baskın El', _handController.text.isEmpty ? 'Belirtilmemiş' : _handController.text, () => _editField('Baskın El', _handController)),
                      _buildInfoRow('Evre', _stageController.text.isEmpty ? 'Belirtilmemiş' : _stageController.text, () => _editField('Evre', _stageController)),
                      
                      const SizedBox(height: 15),
                      
                      // Veri paylaşımı onayı
                      Row(
                        children: [
                          Checkbox(
                            value: _consent,
                            onChanged: (value) {
                              setState(() {
                                _consent = value ?? false;
                              });
                            },
                          ),
                          Expanded(
                            child: Text(
                              'Veri Paylaşımı: ${_consent ? 'Onaylandı' : 'Onaylanmadı'}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // İleri butonu
                RoundedButton(
                  text: 'İleri',
                  onPressed: () => context.go('/phalen-test'),
                  width: 180,
                  height: 50,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, VoidCallback onEdit) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$label: $value',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          TextButton(
            onPressed: onEdit,
            child: const Text(
              'Düzenle',
              style: TextStyle(
                fontSize: 14,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}



