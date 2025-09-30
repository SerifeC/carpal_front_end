import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/rounded_button.dart';
import '../services/auth_service.dart';
import '../services/language_service.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Scaffold(
          body: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: GradientBackground(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Üst kısım - Kullanıcı bilgileri ve dil seçeneği
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageService.getText('welcome'),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Consumer<AuthService>(
                                builder: (context, authService, child) {
                                  return Text(
                                    authService.currentUser?.email ?? languageService.getText('user'),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white70,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              // Dil değiştirme butonu
                              IconButton(
                                onPressed: () => languageService.toggleLanguage(),
                                icon: const Icon(
                                  Icons.language,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                tooltip: languageService.getText('language'),
                              ),
                              // Ayarlar butonu
                              IconButton(
                                onPressed: () => context.go('/settings'),
                                icon: const Icon(
                                  Icons.settings,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      
                      // Ana menü butonları - Sadece 3 ana buton
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Profil butonu
                              _buildMainMenuCard(
                                context,
                                languageService.getText('profile'),
                                'assets/images/profile.png',
                                () => context.go('/profile'),
                                Colors.blue,
                              ),
                              const SizedBox(height: 20),
                              
                              // Geçmiş butonu
                              _buildMainMenuCard(
                                context,
                                languageService.getText('history'),
                                'assets/images/history.png',
                                () => context.go('/history'),
                                Colors.green,
                              ),
                              const SizedBox(height: 20),
                              
                              // Yeni test başlat butonu
                              _buildMainMenuCard(
                                context,
                                languageService.getText('start_new_test'),
                                'assets/images/main_phone.png',
                                () => context.go('/phalen-test-1-prep'),
                                Colors.orange,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      // Çıkış butonu
                      const SizedBox(height: 20),
                      RoundedButton(
                        text: languageService.getText('logout'),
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
          ),
        );
      },
    );
  }

  Widget _buildMainMenuCard(
    BuildContext context,
    String title,
    String imagePath,
    VoidCallback onTap,
    Color color,
  ) {
    return Card(
      elevation: 12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(25),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath,
                width: 60,
                height: 60,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
