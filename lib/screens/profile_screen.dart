import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/auth_service.dart';
import '../services/firebase_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _userProfile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final firebaseService = Provider.of<FirebaseService>(context, listen: false);
      final profile = await firebaseService.getUserProfile();
      setState(() {
        _userProfile = profile;
        _isLoading = false;
      });
    } catch (e) {
      print('Profil yükleme hatası: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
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
                // Profil bilgileri
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                          children: [
                            const CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.blue,
                              child: Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Consumer<AuthService>(
                              builder: (context, authService, child) {
                                return Text(
                                  authService.currentUser?.email ?? 'Kullanıcı',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 20),
                            
                            // Kullanıcı detayları
                            if (_userProfile != null) ...[
                              _buildProfileDetail('Doğum Tarihi', _userProfile!['birthDate'] ?? 'Belirtilmemiş'),
                              _buildProfileDetail('Doğum Yeri', _userProfile!['birthPlace'] ?? 'Belirtilmemiş'),
                              _buildProfileDetail('Cinsiyet', _userProfile!['gender'] ?? 'Belirtilmemiş'),
                              _buildProfileDetail('Baskın El', _userProfile!['dominantHand'] ?? 'Belirtilmemiş'),
                            ],
                            
                            const SizedBox(height: 20),
                            
                            // Düzenle butonu
                            RoundedButton(
                              text: 'Profili Düzenle',
                              onPressed: () => _showEditProfileDialog(),
                              width: double.infinity,
                              height: 40,
                              backgroundColor: Colors.blue,
                              textColor: Colors.white,
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 30),
                
                // Menü seçenekleri
                Expanded(
                  child: ListView(
                    children: [
                      _buildProfileOption(
                        context,
                        'Test Geçmişi',
                        Icons.history,
                        () => context.go('/history'),
                      ),
                      _buildProfileOption(
                        context,
                        'Ayarlar',
                        Icons.settings,
                        () => context.go('/settings'),
                      ),
                      _buildProfileOption(
                        context,
                        'Hakkında',
                        Icons.info,
                        () => context.go('/about'),
                      ),
                    ],
                  ),
                ),
                
                // Çıkış butonu
                RoundedButton(
                  text: 'Çıkış Yap',
                  onPressed: () async {
                    await Provider.of<AuthService>(context, listen: false).signOut();
                    if (context.mounted) {
                      context.go('/login');
                    }
                  },
                  width: double.infinity,
                  height: 50,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog() {
    final birthDateController = TextEditingController(text: _userProfile?['birthDate'] ?? '');
    final birthPlaceController = TextEditingController(text: _userProfile?['birthPlace'] ?? '');
    String selectedGender = _userProfile?['gender'] ?? 'Erkek';
    String selectedDominantHand = _userProfile?['dominantHand'] ?? 'Sağ';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Profili Düzenle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: birthDateController,
                  decoration: const InputDecoration(
                    labelText: 'Doğum Tarihi',
                    hintText: 'GG/AA/YYYY',
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: birthPlaceController,
                  decoration: const InputDecoration(
                    labelText: 'Doğum Yeri',
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedGender,
                  decoration: const InputDecoration(labelText: 'Cinsiyet'),
                  items: ['Erkek', 'Kadın'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedGender = newValue!;
                    });
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedDominantHand,
                  decoration: const InputDecoration(labelText: 'Baskın El'),
                  items: ['Sağ', 'Sol'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedDominantHand = newValue!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('İptal'),
            ),
            TextButton(
              onPressed: () async {
                try {
                  final firebaseService = Provider.of<FirebaseService>(context, listen: false);
                  await firebaseService.saveUserProfile({
                    'birthDate': birthDateController.text,
                    'birthPlace': birthPlaceController.text,
                    'gender': selectedGender,
                    'dominantHand': selectedDominantHand,
                  });
                  
                  Navigator.of(context).pop();
                  _loadUserProfile(); // Profili yeniden yükle
                  
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profil başarıyla güncellendi')),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Hata: $e')),
                    );
                  }
                }
              },
              child: const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
